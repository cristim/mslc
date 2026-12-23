// A store goes through the reference a named member function or a helper returns.
// EXPECT: valid
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;

struct S {
    int v[4];
    device int& at(int k) device { return v[k]; }
    thread int& slot(int k) thread { int j = k & 3; return v[j]; }
};

static device int& pick(device int* p, uint i) { return p[i]; }
static void inc(device int& a) { a += 1; }

kernel void k(device S* s [[buffer(0)]], device int* out [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    s[i].at(1) = 2;
    s[i].at(2) += 5;
    pick(out, i) = int(i);
    pick(out, i)--;
    inc(pick(out, i + 1));
    S t = { { 0, 0, 0, 0 } };
    t.slot(i) = 1;
    out[i] += t.v[1];
}
