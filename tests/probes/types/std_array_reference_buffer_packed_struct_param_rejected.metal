// EXPECT: error packed or unaligned array member
// An unaligned array<T, N> member of a __attribute__((packed)) struct cannot bind device array<T, N>&.
#include <metal_stdlib>
using namespace metal;
struct __attribute__((packed)) S { char c; array<uint, 4> a; };
static void f(device array<uint, 4> &r) { r[0] = 1; }
kernel void k(device S *s [[buffer(0)]]) { f(s[0].a); }
