// EXPECT: valid
// DISASM: InterpolateAtOffset
//
// A discarded interpolation is not taken for a member function of the same name that the source declares.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct S { float x; float interpolate_at_center() const thread { return x; } };
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> b; };
fragment float4 f(In in [[stage_in]]) { in.b.interpolate_at_center(); S s = { 1.0 }; return float4(s.interpolate_at_center()); }
