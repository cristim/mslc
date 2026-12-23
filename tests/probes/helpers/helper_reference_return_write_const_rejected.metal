// A const reference cannot be stored to, as Apple refuses it.
// EXPECT: error not assignable
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

static device const int& pick(device int* p) { return p[0]; }

kernel void k(device int* out [[buffer(0)]])
{
    pick(out) = 1;
}
