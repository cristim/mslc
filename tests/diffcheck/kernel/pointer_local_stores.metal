#include <metal_stdlib>
// RUN: grid=16 local=8 seed=1 cases=3 elems=256
using namespace metal;
struct S { int a; int b; };
kernel void wr(device int* io [[buffer(0)]], device S* ss [[buffer(1)]], device int3* vv [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    device int* p = io + i * 4 + 1;
    *(p - 1) = 5;
    *p++ = 7;
    (p - 1)[0] += 3;
    device S* s = ss + i * 2 + 1;
    (s - 1)->a = 9;
    (s - 1)[0].b += 2;
    device int3* v = vv + i;
}
