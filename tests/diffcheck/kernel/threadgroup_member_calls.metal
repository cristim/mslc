// Member functions of threadgroup objects, called on a variable and on an element of an array.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct Slot {
    int a;
    int b;
    void set(int x) threadgroup { a = x; b = 0; }
    void add(int x) threadgroup { b += x; a += b; }
    int get() const threadgroup { return a; }
    int both(int k) const threadgroup { int r = a + b; return r * k; }
    void twice(int x) threadgroup { add(x); add(get()); }
};

kernel void threadgroup_member_calls(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]],
    uint l [[thread_position_in_threadgroup]])
{
    threadgroup Slot s[8];
    threadgroup Slot one;
    s[l].set(in[i]);
    s[l].twice(in[i + 32]);
    if (l == 0) {
        one.set(in[i + 64]);
    }
    threadgroup_barrier(mem_flags::mem_threadgroup);
    out[i] = s[l].get();
    out[i + 32] = s[7 - l].both(3);
    out[i + 64] = one.get() + s[(l + 1) & 7].get();
}
