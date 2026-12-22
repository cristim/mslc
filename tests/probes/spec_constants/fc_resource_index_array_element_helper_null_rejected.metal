// EXPECT: error is handed to "isNull", which calls is_null_texture on it
// An element picked at run time, from an array at a constant index, to a helper that tests it.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
bool isNull(texture2d<float> t) { return is_null_texture(t); }
kernel void k(array<texture2d<float>, 2> t [[texture(c)]], device int *o [[buffer(0)]],
              uint g [[thread_position_in_grid]]) { o[0] = isNull(t[g % 2]); }
