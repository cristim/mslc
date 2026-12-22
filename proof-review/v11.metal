// EXPECT error
// MSL 6.8: read takes a uint2 or ushort2 coordinate, not a bfloat2, which mslc stores as ushorts.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float, access::read> t [[texture(0)]], device bfloat2* a [[buffer(0)]], device float4* o [[buffer(1)]]) {
    o[0] = t.read(a[0]);
}
