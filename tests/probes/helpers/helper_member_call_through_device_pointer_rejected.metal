// A member that is not marked device cannot be called through a device pointer, as Apple refuses it.
// EXPECT: error is called on an object in device
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { int v; void set(int x) { v = x; } };

kernel void k(device S* s [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    (s + i)->set(1);
}
