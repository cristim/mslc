// EXPECT: error interpolation::perspective or
//
// P is the library's type, not one of the same name in the source.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
namespace interpolation { struct perspective {}; }
struct In { metal::interpolant<float4, interpolation::perspective> c; };
fragment float4 f(In in [[stage_in]]) { return float4(0); }
