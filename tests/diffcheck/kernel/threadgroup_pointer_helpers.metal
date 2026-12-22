// RUN: grid=64 local=16 cases=3
// A [[threadgroup(n)]] argument and a threadgroup array through helpers (MSL 4.4): whole, from an element, from a
// pointer local, and through a nested helper.
// No element is written by two threads: put fills v[0..15], nested fills v[16..31].
#include <metal_stdlib>
using namespace metal;
void put(threadgroup float* q, uint i, float v) { q[i] = v; }
float get(const threadgroup float* q, uint i) { return q[i]; }
void nested(threadgroup float* q, uint i, float v) { put(q + 1, i, v); }
kernel void threadgroup_pointer_helpers(device float* out [[buffer(0)]], const device float* in [[buffer(1)]],
    threadgroup float* t [[threadgroup(0)]], uint g [[thread_position_in_grid]],
    uint l [[thread_position_in_threadgroup]])
{
    threadgroup float v[32];
    put(t, l, in[g]);
    put(v, l, in[g] * 2.0f);
    nested(&v[15], l, in[g] * 3.0f);
    threadgroup_barrier(mem_flags::mem_threadgroup);
    uint j = 15u - l;
    threadgroup float* p = v + 16;
    out[g] = get(t, j) + get(v, j) + get(p, j) + get(&t[0], l);
}
