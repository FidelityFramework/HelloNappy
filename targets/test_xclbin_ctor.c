#include <dlfcn.h>
#include <stdio.h>
#include <string.h>
#include <stdint.h>

/* Replicate exactly what Composer emits for the xclbin constructor call:
   dlopen("libxrt_coreutil.so", RTLD_LAZY)
   dlsym(handle, "_ZN3xrt6xclbinC1ERKSt17basic_string_viewIcSt11char_traitsIcEE")
   Build string_view {const char*, size_t} on stack
   Call constructor(this_ptr, &string_view)
*/

int main(void) {
    void *handle = dlopen("libxrt_coreutil.so", 1); /* RTLD_LAZY = 1 */
    if (!handle) {
        fprintf(stderr, "dlopen failed: %s\n", dlerror());
        return 1;
    }
    printf("dlopen: handle=%p\n", handle);

    /* xrt::xclbin::xclbin(const std::string_view&) */
    typedef void (*xclbin_ctor_sv)(void *, const void *);
    xclbin_ctor_sv ctor = (xclbin_ctor_sv)dlsym(
        handle, "_ZN3xrt6xclbinC1ERKSt17basic_string_viewIcSt11char_traitsIcEE");
    if (!ctor) {
        fprintf(stderr, "dlsym failed: %s\n", dlerror());
        return 1;
    }
    printf("dlsym: ctor=%p\n", (void *)ctor);

    /* string_view: 16-byte POD {const char* data, size_t length} */
    const char *path = "HelloNappyKernel.xclbin";
    struct { const char *data; uint64_t size; } sv = { path, 23 };
    printf("string_view: data=%p size=%lu str=\"%s\"\n", sv.data, sv.size, sv.data);

    /* pimpl storage: 16 bytes (shared_ptr<xclbin_impl>) */
    char storage[16];
    memset(storage, 0, 16);
    printf("pimpl storage at %p\n", storage);

    printf("Calling xclbin constructor...\n");
    ctor(storage, &sv);
    printf("Constructor returned successfully.\n");

    /* Clean up: call destructor if exported */
    typedef void (*xclbin_dtor)(void *);
    xclbin_dtor dtor = (xclbin_dtor)dlsym(
        handle, "_ZN3xrt6xclbinD1Ev");
    if (dtor) {
        printf("Calling destructor...\n");
        dtor(storage);
    }

    dlclose(handle);
    return 0;
}
