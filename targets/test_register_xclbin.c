/// test_register_xclbin.c — Isolates whether the double-free crash at
/// device.register_xclbin is an XRT issue or a Clef ABI mismatch.
///
/// Tests the full sequence: device(0) → xclbin(axlf*) → device.register_xclbin(xclbin)
///
/// Also dumps the first 16 bytes of the register_xclbin function to detect
/// whether it uses a hidden sret pointer (MEMORY return classification under
/// SysV x86_64), which would shift all argument registers by one position.
///
/// Build: gcc -o test_register_xclbin test_register_xclbin.c -ldl
/// Run:   LD_LIBRARY_PATH=/opt/xilinx/xrt/lib ./test_register_xclbin

#include <dlfcn.h>
#include <stdio.h>
#include <string.h>
#include <stdint.h>
#include <stdlib.h>

int main(void) {
    void *handle = dlopen("libxrt_coreutil.so", 1);
    if (!handle) { fprintf(stderr, "dlopen: %s\n", dlerror()); return 1; }
    printf("dlopen: handle=%p\n", handle);

    // ─── Resolve symbols ───
    typedef void (*device_ctor)(void *, unsigned int);
    typedef void (*device_dtor)(void *);
    typedef void (*xclbin_ctor_axlf)(void *, const void *);
    // Two hypotheses for register_xclbin return convention:
    //   (A) xrt::uuid returned in rax:rdx (REGISTER): (device*, xclbin*) -> uuid
    //   (B) xrt::uuid returned via sret (MEMORY):     (uuid*, device*, xclbin*) -> void
    typedef void (*register_xclbin_fn)(void *, const void *);  // generic 2-arg
    typedef void (*register_xclbin_sret_fn)(void *, void *, const void *);  // 3-arg sret

    device_ctor dev_ctor = (device_ctor)dlsym(handle,
        "_ZN3xrt6deviceC1Ej");
    device_dtor dev_dtor = (device_dtor)dlsym(handle,
        "_ZN3xrt6deviceD1Ev");
    xclbin_ctor_axlf xcl_ctor = (xclbin_ctor_axlf)dlsym(handle,
        "_ZN3xrt6xclbinC1EPK4axlf");
    void *reg_sym = dlsym(handle,
        "_ZN3xrt6device15register_xclbinERKNS_6xclbinE");

    if (!dev_ctor) { fprintf(stderr, "missing device ctor\n"); return 1; }
    if (!dev_dtor) { fprintf(stderr, "missing device dtor\n"); return 1; }
    if (!xcl_ctor) { fprintf(stderr, "missing xclbin ctor\n"); return 1; }
    if (!reg_sym)  { fprintf(stderr, "missing register_xclbin\n"); return 1; }

    printf("device ctor:       %p\n", (void *)dev_ctor);
    printf("device dtor:       %p\n", (void *)dev_dtor);
    printf("xclbin ctor(axlf): %p\n", (void *)xcl_ctor);
    printf("register_xclbin:   %p\n", reg_sym);

    // ─── Dump first 32 bytes of register_xclbin to inspect prologue ───
    printf("\nregister_xclbin prologue (32 bytes):\n  ");
    unsigned char *code = (unsigned char *)reg_sym;
    for (int i = 0; i < 32; i++) {
        printf("%02x ", code[i]);
        if (i == 15) printf("\n  ");
    }
    printf("\n");

    // ─── Step 1: Construct device(0) ───
    printf("\n=== Step 1: device(0) ===\n");
    char dev_storage[16];
    memset(dev_storage, 0, 16);
    dev_ctor(dev_storage, 0);
    printf("  Device constructed. storage: %02x%02x%02x%02x %02x%02x%02x%02x\n",
        (unsigned char)dev_storage[0], (unsigned char)dev_storage[1],
        (unsigned char)dev_storage[2], (unsigned char)dev_storage[3],
        (unsigned char)dev_storage[4], (unsigned char)dev_storage[5],
        (unsigned char)dev_storage[6], (unsigned char)dev_storage[7]);

    // ─── Step 2: Read xclbin, construct from axlf* ───
    printf("\n=== Step 2: xclbin(axlf*) ===\n");
    FILE *f = fopen("HelloNappyKernel.xclbin", "rb");
    if (!f) { fprintf(stderr, "fopen failed\n"); dev_dtor(dev_storage); return 1; }
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    printf("  file size: %ld bytes\n", sz);

    char *buf = (char *)malloc(sz);
    fread(buf, 1, sz, f);
    fclose(f);

    char xcl_storage[16];
    memset(xcl_storage, 0, 16);
    xcl_ctor(xcl_storage, buf);
    printf("  Xclbin constructed. storage: %02x%02x%02x%02x %02x%02x%02x%02x\n",
        (unsigned char)xcl_storage[0], (unsigned char)xcl_storage[1],
        (unsigned char)xcl_storage[2], (unsigned char)xcl_storage[3],
        (unsigned char)xcl_storage[4], (unsigned char)xcl_storage[5],
        (unsigned char)xcl_storage[6], (unsigned char)xcl_storage[7]);

    // ─── Step 3a: Test register_xclbin WITHOUT sret (hypothesis A) ───
    // Only run this if the prologue doesn't suggest sret.
    // For safety, test with sret first since it's the non-crashing variant
    // if sret is actually expected.
    printf("\n=== Step 3: register_xclbin (with sret, hypothesis B) ===\n");
    printf("  Testing with hidden sret pointer...\n");
    char uuid_storage[16];
    memset(uuid_storage, 0, 16);

    // Call as sret: (uuid_out, device, xclbin)
    register_xclbin_sret_fn reg_sret = (register_xclbin_sret_fn)reg_sym;
    reg_sret(uuid_storage, dev_storage, xcl_storage);
    printf("  register_xclbin returned (sret path).\n");
    printf("  UUID bytes: ");
    for (int i = 0; i < 16; i++) printf("%02x", (unsigned char)uuid_storage[i]);
    printf("\n");

    // Verify device storage wasn't corrupted
    printf("  Device storage after: %02x%02x%02x%02x %02x%02x%02x%02x\n",
        (unsigned char)dev_storage[0], (unsigned char)dev_storage[1],
        (unsigned char)dev_storage[2], (unsigned char)dev_storage[3],
        (unsigned char)dev_storage[4], (unsigned char)dev_storage[5],
        (unsigned char)dev_storage[6], (unsigned char)dev_storage[7]);

    // ─── Cleanup ───
    free(buf);
    dev_dtor(dev_storage);
    printf("\nDone.\n");

    dlclose(handle);
    return 0;
}
