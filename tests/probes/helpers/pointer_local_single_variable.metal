// EXPECT: valid
//
// MSL 4.3: a thread pointer local to a whole scalar, vector or struct variable reads and writes it.
#include <metal_stdlib>
using namespace metal;
struct S { float a; };
kernel void pointer_local_single_variable(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1;
    float2 v = float2(1, 2);
    S s = { 3 };
    thread float* p = &x;
    thread float2* q = &v;
    auto r = &s;
    *p += 1;
    p[0] += 1;
    q->y = 4;
    r->a = 5;
    out[i] = *p + x + v.y + s.a + (*q).x;
}
