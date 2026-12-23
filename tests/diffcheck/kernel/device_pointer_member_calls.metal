// Member functions called with -> on device pointers.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct S { int a; int b; int c; int d;
    int sum() const device { return a + b; }
    void set(int x) device { a = x; }
    void bump(int x) device { b += x; }
};

kernel void device_pointer_member_calls(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device S* s = (device S*)out;
    device S* p = s + i;
    p->set(in[i]);
    p->bump(in[i + 32]);
    (s + i + 32)->set(p->sum());
    ((device S*)out + i)->bump(in[i + 64]);
}
