// EXPECT: error is_null_texture is not lowered on a texture whose [[texture]] index is a function constant
// MSL 5.8.1.4. The null flag word is found by Metal index.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(texture2d<float> t [[texture(c)]], device int *o [[buffer(0)]]) { o[0] = is_null_texture(t); }
