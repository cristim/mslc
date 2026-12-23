// EXPECT: valid
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Location 0
// DISASM-CAPTURE: OpDecorate (%[0-9]+) NoPerspective
// DISASM-MATCH-CAPTURED: OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtCentroid $1
// DISASM-MATCH-CAPTURED: OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtSample $2 %[0-9A-Za-z_]+
// DISASM-NOT: OpSelect
//
// P is part of the type: each overload takes its own input. An explicit template argument names it too.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> a; interpolant<float4, interpolation::no_perspective> n; };
static float4 g(interpolant<float4, interpolation::perspective> c) { return c.interpolate_at_centroid(); }
static float4 g(interpolant<float4, interpolation::no_perspective> c) { return c.interpolate_at_sample(0); }
template<typename T> static T same(T value) { return value; }
fragment float4 f(In in [[stage_in]]) { return g(same<interpolant<float4, interpolation::perspective>>(in.a)) + g(in.n); }
