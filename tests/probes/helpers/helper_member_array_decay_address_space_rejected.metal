// A decayed array keeps its address space: a constant one does not reach a device pointer.
// EXPECT: error does not convert between address spaces
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { int v[4]; };

static int sum(device const int* p) { return p[0]; }

kernel void k(constant S* c [[buffer(0)]], device int* out [[buffer(1)]])
{
    out[0] = sum(c->v);
}
