// Member functions and subscripts on device and threadgroup objects.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

template <typename T, size_t N> struct Wrap {
    T elements[N];
    thread T& operator[](size_t p) thread { return elements[p]; }
    constexpr const thread T& operator[](size_t p) const thread { return elements[p]; }
    device T& operator[](size_t p) device { return elements[p]; }
    constexpr const device T& operator[](size_t p) const device { return elements[p]; }
    threadgroup T& operator[](size_t p) threadgroup { return elements[p]; }
};

struct S { Wrap<int, 4> v;
    int get(int i) const device { return v[i]; }
    void add(int i, int x) device { v[i] += x; }
};

kernel void address_space_member_functions(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]],
    uint l [[thread_position_in_threadgroup]])
{
    threadgroup Wrap<int, 8> g;
    g[l] = in[i + 96];
    g[l] += 3;
    Wrap<int, 4> t;
    t[1] = in[i + 128];
    device S *s = (device S *)out;
    s[i].v[0] = in[i];
    s[i].v[1] = g[l];
    s[i].v[2] = t[1];
    s[i].v[3] = 1;
    s[i].add(3, in[i + 32]);
    s[i].v[2] += s[i].get(0);
    s[i].v[0] = s[i].v[3] + s[i].get(1);
}
