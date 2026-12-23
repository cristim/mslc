// EXPECT: valid
// A helper that takes a texture array tests an element by the array's Metal index, which the call passes
// (cristim/mslc#514).
// DISASM-MATCH: OpFunctionCall %bool %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_4[^0-9]
// DISASM: OpVectorExtractDynamic
#include <metal_stdlib>
using namespace metal;
bool f(array<texture2d<float>, 2> t) { return is_null_texture(t[0]); }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 2> t [[texture(4)]]) {
    o[0] = f(t);
}
