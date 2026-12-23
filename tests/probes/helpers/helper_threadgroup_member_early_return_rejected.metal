// A threadgroup member that returns early is not inlined.
// EXPECT: error returns early
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { int v; int get() threadgroup { if (v > 0) { return 1; } return v; } };

kernel void k(device int* out [[buffer(0)]])
{
    threadgroup S s;
    out[0] = s.get();
}
