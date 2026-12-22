// EXPECT valid
// Overloads: a bfloat3 takes its own overload, a half3 and a float3 theirs, a bfloat its own; T and N deduce.
#include <metal_stdlib>
using namespace metal;
int f(float3 x) { return 1; }
int f(half3 x) { return 2; }
int f(bfloat3 x) { return 3; }
int f(ushort3 x) { return 4; }
template <typename T> T first(vec<T, 3> x) { return x.x; }
kernel void k(device int* o [[buffer(0)]], device bfloat3* a [[buffer(1)]], device half3* h [[buffer(2)]]) {
    o[0] = f(a[0]) * 100 + f(h[0]) * 10 + f(float3(a[1]));
    a[2].x = first(a[0]);
}
