// A packed place does not bind a reference to the unpacked vector, as Apple refuses it.
// EXPECT: error is not the type of parameter
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S { packed_int3 p; int n; };

static void f(device int3& p) { p = int3(1); }

kernel void k(device S* s [[buffer(0)]])
{
    f(s[0].p);
}
