// EXPECT: error is handed to "isNull", which calls is_null_texture on it
// Issues #528 and #514: a helper gets a texture's Metal index for the flag words, and this one has none.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
bool isNull(texture2d<float> t) { return is_null_texture(t); }
kernel void k(texture2d<float> t [[texture(c)]], device int *o [[buffer(0)]]) { o[0] = isNull(t); }
