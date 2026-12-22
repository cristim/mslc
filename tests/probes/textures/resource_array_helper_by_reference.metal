// EXPECT: valid
// Arrays of textures and of samplers taken by thread reference in a fragment function.
// DISASM: OpFunctionCall
// DISASM-NOT: ArrayDynamicIndexing
#include <metal_stdlib>
using namespace metal;
float4 f(thread const array<texture2d<float>, 2>& t, thread const array<sampler, 2>& s, float2 uv) {
    return t[1].sample(s[0], uv);
}
fragment float4 k(array<texture2d<float>, 2> t, array<sampler, 2> s, float4 p [[position]]) {
    return f(t, s, p.xy);
}
