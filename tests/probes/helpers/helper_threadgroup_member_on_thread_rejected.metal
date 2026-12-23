// A threadgroup member cannot be called on a thread object, as Apple refuses it.
// EXPECT: error threadgroup
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { int v; int get() threadgroup { return v; } };

kernel void k(device int* out [[buffer(0)]])
{
    S s;
    s.v = 1;
    out[0] = s.get();
}
