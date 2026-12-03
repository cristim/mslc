// EXPECT: error function "metal::precise::length_squared" is not a builtin mslc recognises
// Apple: no member named 'length_squared' in namespace 'metal::precise'.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float4* out [[buffer(0)]]) {
    out[0].x = metal::precise::length_squared(out[1]);
}
