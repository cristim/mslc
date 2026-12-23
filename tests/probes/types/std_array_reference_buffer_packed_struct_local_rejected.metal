// EXPECT: error packed or unaligned array member
// A local device reference to an unaligned array<T, N> member of a __attribute__((packed)) struct is refused.
#include <metal_stdlib>
using namespace metal;
struct __attribute__((packed)) S { char c; array<uint, 4> a; };
kernel void k(device S *s [[buffer(0)]]) { device array<uint, 4> &r = s[0].a; r[0] = 1; }
