// EXPECT: valid
// RUN: grid=64 local=8 cases=3
// DISASM-NOT: OpAtomicFAddEXT
// DISASM: OpFUnordEqual
// compare_exchange_weak on an atomic_float exchanges on bits and reports success by an unordered float equality.
// The value check against Apple is tests/diffcheck/kernel/atomic_float_compare.metal.
// The expected value is the stored one with its sign flipped on odd threads, so both cases are hit for every
// value diffcheck seeds (zeros, NaNs, infinities, ordinary floats).
#include <metal_stdlib>
using namespace metal;
kernel void atomic_float_compare_bits(device atomic_float* t [[buffer(0)]], device float* out [[buffer(1)]],
                                      device float* seen [[buffer(2)]], uint g [[thread_position_in_grid]])
{
    float now = atomic_load_explicit(&t[g], memory_order_relaxed);
    float e = as_type<float>(as_type<uint>(now) ^ ((g & 1u) ? 0x80000000u : 0u));
    bool ok = atomic_compare_exchange_weak_explicit(&t[g], &e, 7.0f, memory_order_relaxed, memory_order_relaxed);
    out[g] = ok ? 1.0f : 0.0f;
    seen[g] = e;
    float old = atomic_exchange_explicit(&t[g], -0.0f, memory_order_relaxed);
    atomic_store_explicit(&t[g], old, memory_order_relaxed);
}
