// compare_exchange_weak on an atomic_float over every pair of special values: memory is written only when the
// bits match, success is reported by an unordered float equality of the old value and expected (Apple).
// RUN: grid=64 local=8 cases=1
#include <metal_stdlib>
using namespace metal;
kernel void cas(device atomic_float* t [[buffer(0)]], device float* out [[buffer(1)]], device float* seen [[buffer(2)]], uint g [[thread_position_in_grid]])
{
    const uint N = 0x7fc00000u;
    float v[8] = { 0.0f, -0.0f, 1.0f, 2.0f, as_type<float>(N), as_type<float>(N|1u), INFINITY, -1.0f };
    float s = v[g & 7u]; float x = v[(g >> 3) & 7u];
    atomic_store_explicit(&t[g], s, memory_order_relaxed);
    float e = x;
    bool ok = atomic_compare_exchange_weak_explicit(&t[g], &e, 7.0f, memory_order_relaxed, memory_order_relaxed);
    out[g] = ok ? 1.0f : 0.0f;
    seen[g] = e;
}
