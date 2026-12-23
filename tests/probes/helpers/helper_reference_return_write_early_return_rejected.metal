// The callee is inlined, so it cannot return early.
// EXPECT: error returns early
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

static device int& pick(device int* p, int i) { if (i > 0) { return p[i]; } return p[0]; }

kernel void k(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    pick(out, int(i)) = 1;
}
