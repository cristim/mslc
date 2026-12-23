// Member functions of a threadgroup object are inlined where they are called.
// EXPECT: valid
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S {
    int v;
    int get() const threadgroup { return v; }
    void set(int x) threadgroup { v = x; }
    void bump(int x) threadgroup { set(get() + x); }
};

kernel void k(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    threadgroup S s[4];
    threadgroup S one;
    one.set(1);
    s[i & 3].bump(one.get());
    out[i] = s[i & 3].get();
}
