// EXPECT: valid
// RUN: vertex=vs fragment=fs cases=1
// DIFFCHECK-POSITION: pos
// Braced returns from both stages, drawn on Apple and lavapipe and compared.
#include <metal_stdlib>
using namespace metal;
struct VIn { float4 pos [[attribute(0)]]; };
struct VOut { float4 pos [[position]]; float2 uv; };
vertex VOut vs(VIn in [[stage_in]]) { return {in.pos, float2{in.pos.x, 0.5}}; }
fragment float4 fs(VOut in [[stage_in]]) { return {in.uv.x, in.uv.y, 0.25, 1}; }
