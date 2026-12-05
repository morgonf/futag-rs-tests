//903712592
#include <stdio.h>
#include <stddef.h>
#include <time.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#ifdef __cplusplus
extern "C" {
#endif
#include "config.h"
#ifdef __cplusplus
}
#endif
#ifdef __cplusplus
extern "C" {
#endif
#include "math_compat.h"
#ifdef __cplusplus
}
#endif
#include <assert.h>
#include <errno.h>
#include <limits.h>
#include <math.h>
#ifdef __cplusplus
extern "C" {
#endif
#include "debug.h"
#ifdef __cplusplus
}
#endif
#ifdef __cplusplus
extern "C" {
#endif
#include "json_inttypes.h"
#ifdef __cplusplus
}
#endif
#ifdef __cplusplus
extern "C" {
#endif
#include "json_object.h"
#ifdef __cplusplus
}
#endif
#ifdef __cplusplus
extern "C" {
#endif
#include "json_object_private.h"
#ifdef __cplusplus
}
#endif
#ifdef __cplusplus
extern "C" {
#endif
#include "json_tokener.h"
#ifdef __cplusplus
}
#endif
#ifdef __cplusplus
extern "C" {
#endif
#include "json_util.h"
#ifdef __cplusplus
}
#endif
#ifdef __cplusplus
extern "C" {
#endif
#include "strdup_compat.h"
#ifdef __cplusplus
}
#endif
#include <locale.h>

extern "C" int LLVMFuzzerTestOneInput(uint8_t * Fuzz_Data, size_t Fuzz_Size){
    if (Fuzz_Size < 1 * sizeof(char)) return 0;
    // Sizes of strings and files: 2 bytes each from the end of the
    // data, except the last, which takes the rest.
    size_t futag_fixed = 0;
    if (Fuzz_Size < futag_fixed + 0) return 0;
    size_t futag_rem = Fuzz_Size - futag_fixed - 0;
    size_t dyn_cstring_size[1];
    dyn_cstring_size[0] = futag_rem / 1;
    uint8_t * futag_pos = Fuzz_Data;
    //GEN_CSTRING1
    char * rstr_str = (char *) malloc((dyn_cstring_size[0] + 1)* sizeof(char));
    memset(rstr_str, 0, dyn_cstring_size[0] + 1);
    memcpy(rstr_str, futag_pos, dyn_cstring_size[0]);
    futag_pos += dyn_cstring_size[0];
    const char * str_str = rstr_str;
    
    //FUNCTION_CALL
    json_tokener_parse(str_str );
    //FREE
    if (rstr_str) {
        free(rstr_str);
        rstr_str = NULL;
    }
    return 0;
}
// Compile database: 
/*
command: /opt/futag-llvm/bin/clang -D_GNU_SOURCE -Djson_c_EXPORTS -I/workspace/json-c/json-c-json-c-0.18-20240915 -I/workspace/json-c/json-c-json-c-0.18-20240915/.futag-build  -ffunction-sections -fdata-sections -Wall -Wcast-qual -Wno-error=deprecated-declarations -Wextra -Wwrite-strings -Wno-unused-parameter -Wstrict-prototypes -g -fPIC   -D JSON_C_DLL -D_REENTRANT -o CMakeFiles/json-c.dir/json_tokener.c.o -c /workspace/json-c/json-c-json-c-0.18-20240915/json_tokener.c
location: /workspace/json-c/json-c-json-c-0.18-20240915/.futag-build
file: /workspace/json-c/json-c-json-c-0.18-20240915/json_tokener.c
*/

// Compile command:
/* 
/opt/futag-llvm/bin/clang++ -fsanitize=address,fuzzer -g -O0 -ferror-limit=1 -D_GNU_SOURCE -Djson_c_EXPORTS -D JSON_C_DLL -D_REENTRANT -I/workspace/json-c/json-c-json-c-0.18-20240915 -I/workspace/json-c/json-c-json-c-0.18-20240915/.futag-build -I/home/thientc/Futag-tests/json-c  /workspace/json-c/json-c-json-c-0.18-20240915/futag-fuzz-drivers-memcpy/succeeded/json_tokener_parse/json_tokener_parse.1/json_tokener_parse.1.cpp -o /workspace/json-c/json-c-json-c-0.18-20240915/futag-fuzz-drivers-memcpy/succeeded/json_tokener_parse/json_tokener_parse.1/json_tokener_parse.1.out -Wl,--start-group /workspace/json-c/json-c-json-c-0.18-20240915/.futag-build/libjson-c.a -Wl,--end-group
 */

// Error log:
/* 

 */
