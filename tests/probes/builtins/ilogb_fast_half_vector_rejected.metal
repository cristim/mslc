// EXPECT: error no overload of "metal::fast::ilogb"
// The fast and precise variants take float vectors; a half vector does not convert.
#include <metal_stdlib>
using namespace metal;
kernel void k(device int3* o [[buffer(0)]], device const half3* h [[buffer(1)]]) { o[0] = fast::ilogb(h[0]); }
