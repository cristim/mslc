// EXPECT: valid
// A wrapper template whose subscript is declared for every address space, as generated MSL does.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
template <typename T, size_t N> struct Wrap {
    T elements[N];
    thread T& operator[](size_t p) thread { return elements[p]; }
    constexpr const thread T& operator[](size_t p) const thread { return elements[p]; }
    device T& operator[](size_t p) device { return elements[p]; }
    constexpr const device T& operator[](size_t p) const device { return elements[p]; }
    constexpr const constant T& operator[](size_t p) const constant { return elements[p]; }
    threadgroup T& operator[](size_t p) threadgroup { return elements[p]; }
    constexpr const threadgroup T& operator[](size_t p) const threadgroup { return elements[p]; }
};
struct B { Wrap<float, 4> v; };
kernel void member_address_space_subscript(device B *d [[buffer(0)]], const device B &r [[buffer(1)]],
    constant B &c [[buffer(2)]], device float *o [[buffer(3)]], uint i [[thread_position_in_grid]]) {
    threadgroup Wrap<float, 4> g;
    Wrap<float, 4> t;
    t[0] = c.v[1];
    g[1] = r.v[2] + t[0];
    g[1] += 1.0f;
    d[i].v[1] = g[1];
    d[i].v[2] += d[i].v[1];
    o[i] = d[i].v[2];
}
