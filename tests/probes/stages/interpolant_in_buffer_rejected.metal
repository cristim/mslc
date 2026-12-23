// EXPECT: error has no memory layout
//
// An interpolant names an input of the function and cannot come from memory.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> c; };
fragment float4 f(device In* p [[buffer(0)]]) { return p->c.interpolate_at_center(); }
