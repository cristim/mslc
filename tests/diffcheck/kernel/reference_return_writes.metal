// Writes through references that named member functions and helper functions return.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

struct Quad {
    int v[4];
    device int& at(int k) device { return v[k]; }
    thread int& slot(int k) thread { return v[k]; }
};

static device int& pick(device int* p, uint i) { return p[i]; }
static device int& second(device int& a) { return a; }
static thread int& same(thread int& a) { return a; }
struct One { int v; };
static thread One& self(thread One& s) { return s; }
static void inc(device int& a, int x) { a += x; }

kernel void reference_return_writes(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device Quad* q = (device Quad*)out;
    q[i].at(0) = in[i];
    q[i].at(1) += in[i + 32];
    q[i].at(2)++;
    pick(out, 4 * 32 + i) = in[i + 64];
    pick(out, 4 * 32 + i) += 1;
    second(out[160 + i]) = in[i + 96];
    inc(pick(out, 192 + i), in[i + 128]);
    Quad t = { { 1, 2, 3, 4 } };
    t.slot(i & 3) = in[i + 160];
    t.slot((i + 1) & 3) += 5;
    Quad u[2] = { { { 1, 1, 1, 1 } }, { { 2, 2, 2, 2 } } };
    u[i & 1].slot(2) = in[i + 192];
    int y = in[i];
    same(y) += 7;
    One o = { in[i] };
    self(o) = One{ in[i + 1] };
    out[224 + i] = t.v[0] + 3 * t.v[1] + 5 * t.v[2] + 7 * t.v[3] + y + 11 * o.v + 13 * u[i & 1].v[2] + 17 * u[1 - (i & 1)].v[2];
}
