// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Input_v4float Input
// DISASM-MATCH-CAPTURED: OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtCentroid $1
// DISASM-NOT: OpSelect
//
// MSL 2.18: a local copy and a helper argument name the input they were copied from.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { interpolant<float4, interpolation::perspective> color; };
static float4 wide(interpolant<float4, interpolation::perspective> c) { return c.interpolate_at_centroid(); }
fragment float4 f(In in [[stage_in]]) { interpolant<float4, interpolation::perspective> c = in.color; return wide(c); }
