// EXPECT: valid
//
// MSL 4.3, 4.4: thread and threadgroup pointer locals, &x and pointers into arrays, are passed to helpers, which
// index, step and pass them on.
#include <metal_stdlib>
using namespace metal;
float first(const thread float* p) { return p[0]; }
float walk(thread float* p) { p += 1; float a = *p++; return a + first(p) + first(p - 1); }
float shared(threadgroup float* p) { return p[-1] + p[0]; }
kernel void helper_pointer_local_argument(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[4] = { 1, 2, 3, 4 };
    float x = 5;
    threadgroup float t[8];
    thread float* p = a + 1;
    thread float* q = &x;
    threadgroup float* r = t + 2;
    t[1] = 1; t[2] = 2;
    out[i] = first(p) + first(q) + first(&a[2]) + first(a) + walk(&a[0]) + walk(p) + shared(r) + shared(&t[2]);
}
