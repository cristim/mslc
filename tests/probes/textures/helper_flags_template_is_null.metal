// EXPECT: valid
// cristim/mslc#514: is_null_texture in a function template's instance, the only test in the file.
// REFLECT: "texture_flags": { "push_constant_offset": 0,
// DISASM-MATCH: OpFunctionCall %bool %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_6[^0-9]
#include <metal_stdlib>
using namespace metal;
template <typename Tex> bool present(Tex t) { return !is_null_texture(t); }
kernel void k(texture2d<float> a [[texture(6)]], device float* o [[buffer(0)]]) { o[0] = present(a); }
