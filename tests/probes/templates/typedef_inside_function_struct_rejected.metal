// EXPECT: error "typedef" inside a function is not supported
// Refs #416: only "typedef type Name;" is lowered in a function; a typedef of a struct or enum tag is not.
#include <metal_stdlib>
using namespace metal;
struct S { float v; };
kernel void k(device float* out [[buffer(0)]]) { typedef struct S T; T t; t.v = 1.0f; out[0] = t.v; }
