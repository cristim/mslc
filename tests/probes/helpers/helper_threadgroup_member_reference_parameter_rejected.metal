// A threadgroup member takes its parameters by value here.
// EXPECT: error is not a value
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { int v; void get(thread int &x) threadgroup { x = v; } };

kernel void k(device int* out [[buffer(0)]])
{
    threadgroup S s;
    int x;
    s.get(x);
    out[0] = x;
}
