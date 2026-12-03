// Right operand first when a call, an atomic, -- or a swizzle compound store sits on either side of an assignment.
// RUN: grid=8 local=8 seed=1 cases=3 elems=64
#include <metal_stdlib>
using namespace metal;
int bump(device int* c) { int r = *c; *c = r + 1; return r; }
kernel void ord3(device int* base [[buffer(0)]], device int* c [[buffer(1)]], device atomic_int* ac [[buffer(2)]], device int4* vv [[buffer(3)]], uint i [[thread_position_in_grid]]) {
    if (i != 0) return;
    base[bump(c) & 7] = bump(c);
    base[atomic_fetch_add_explicit(ac, 1, memory_order_relaxed) & 7] = atomic_fetch_add_explicit(ac, 1, memory_order_relaxed) + 50;
    device int4* v = vv + 3;
    v[0].yz += (v--)->xw;
}
