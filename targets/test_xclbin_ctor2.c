#include <dlfcn.h>
#include <stdio.h>
#include <string.h>
#include <stdint.h>
#include <stdlib.h>

int main(void) {
    void *handle = dlopen("libxrt_coreutil.so", 1);
    if (!handle) { fprintf(stderr, "dlopen: %s\n", dlerror()); return 1; }

    /* Test 1: C API — xrtXclbinAllocFilename (no exceptions) */
    typedef void* (*xrt_alloc_fn)(const char *);
    typedef int (*xrt_free_fn)(void *);
    xrt_alloc_fn xrt_alloc = (xrt_alloc_fn)dlsym(handle, "xrtXclbinAllocFilename");
    xrt_free_fn xrt_free = (xrt_free_fn)dlsym(handle, "xrtXclbinFreeHandle");

    if (xrt_alloc) {
        printf("=== Test 1: C API xrtXclbinAllocFilename ===\n");
        void *xhdl = xrt_alloc("HelloNappyKernel.xclbin");
        if (xhdl) {
            printf("  C API: SUCCESS, handle=%p\n", xhdl);
            if (xrt_free) xrt_free(xhdl);
        } else {
            printf("  C API: FAILED (returned NULL)\n");
        }
    }

    /* Test 2: C++ const std::string& constructor */
    printf("\n=== Test 2: C++ xclbin(const std::string&) ===\n");
    typedef void (*xclbin_ctor_str)(void *, const void *);
    xclbin_ctor_str ctor_str = (xclbin_ctor_str)dlsym(
        handle, "_ZN3xrt6xclbinC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE");
    if (!ctor_str) {
        printf("  dlsym failed for std::string ctor\n");
    } else {
        printf("  ctor_str=%p\n", (void *)ctor_str);
        /* Build GCC __cxx11 std::string with SSO for "HelloNappyKernel.xclbin" (23 chars > 15, no SSO) */
        /* Layout: [0..7] _M_p, [8..15] _M_length, [16..31] _M_local_buf */
        /* For strings > 15 chars, _M_p points to heap. For <= 15, points to _M_local_buf (offset 16). */
        /* 23 chars > 15: need heap alloc. Use SSO local buffer trick: nope, 23 > 15. */
        /* Actually for this test let's just use a real std::string via C++ linkage... */
        /* Simpler: build the string manually. 23 chars fits in stack if we lie about SSO. */
        /* Actually 23 > 15, so SSO doesn't apply. We need a heap-allocated buffer. */
        /* Let's skip this and try the const axlf* constructor instead. */
        printf("  Skipping (requires heap std::string for 23-char path)\n");
    }

    /* Test 3: C++ const axlf* constructor — read file into memory first */
    printf("\n=== Test 3: C++ xclbin(const axlf*) ===\n");
    typedef void (*xclbin_ctor_axlf)(void *, const void *);
    xclbin_ctor_axlf ctor_axlf = (xclbin_ctor_axlf)dlsym(
        handle, "_ZN3xrt6xclbinC1EPK4axlf");
    if (!ctor_axlf) {
        printf("  dlsym failed for axlf ctor\n");
    } else {
        printf("  ctor_axlf=%p\n", (void *)ctor_axlf);
        FILE *f = fopen("HelloNappyKernel.xclbin", "rb");
        if (!f) { printf("  fopen failed\n"); return 1; }
        fseek(f, 0, SEEK_END);
        long sz = ftell(f);
        fseek(f, 0, SEEK_SET);
        printf("  file size: %ld bytes\n", sz);

        char *buf = (char *)malloc(sz);
        fread(buf, 1, sz, f);
        fclose(f);

        /* Verify axlf magic */
        printf("  axlf magic: 0x%02x%02x%02x%02x%02x%02x%02x%02x\n",
               (unsigned char)buf[0], (unsigned char)buf[1],
               (unsigned char)buf[2], (unsigned char)buf[3],
               (unsigned char)buf[4], (unsigned char)buf[5],
               (unsigned char)buf[6], (unsigned char)buf[7]);

        char storage[16];
        memset(storage, 0, 16);
        printf("  Calling xclbin(const axlf*)...\n");
        ctor_axlf(storage, buf);
        printf("  Constructor returned successfully.\n");

        free(buf);

        typedef void (*xclbin_dtor)(void *);
        xclbin_dtor dtor = (xclbin_dtor)dlsym(handle, "_ZN3xrt6xclbinD1Ev");
        if (dtor) { dtor(storage); printf("  Destructor called.\n"); }
    }

    dlclose(handle);
    return 0;
}
