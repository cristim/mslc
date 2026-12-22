// EXPECT valid: a phi and a select of bfloats, a device pointer member, a threadgroup array, a float vector beside a bfloat
#include <metal_stdlib>
using namespace metal;
struct A { device bfloat* p; };
kernel void k(device A& a [[buffer(0)]], device float4* v [[buffer(1)]], threadgroup bfloat* t [[threadgroup(0)]], uint i [[thread_position_in_grid]]) {
    bfloat x = i > 3 ? a.p[i] : t[0];
    bfloat y = i > 2 ? x : -x;
    t[1] = y;
    v[0] = v[1] * x + float4(y, x, 1, 0);
    v[2] = y;
    a.p[0] = x < y ? x : 1;
}
