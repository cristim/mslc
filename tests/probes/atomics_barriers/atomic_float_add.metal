// EXPECT: valid
// RUN: grid=64 local=8 cases=2
// DIFFCHECK-RANGE: n 0 3
// DISASM: OpCapability AtomicFloat32AddEXT
// DISASM: OpExtension "SPV_EXT_shader_atomic_float_add"
// DISASM: OpAtomicFAddEXT
// atomic_float in device memory (Metal 3): add, sub, exchange, load, store and compare_exchange_weak. The
// values are small integers, so the sum does not depend on the order the threads add in. Vulkan needs
// VK_EXT_shader_atomic_float (shaderBufferFloat32Atomics and shaderBufferFloat32AtomicAdd).
#include <metal_stdlib>
using namespace metal;
kernel void atomic_float_add(device atomic_float* total [[buffer(0)]], device atomic_float* low [[buffer(1)]],
                             device float* out [[buffer(2)]], constant uint* n [[buffer(3)]],
                             device float* sub [[buffer(4)]],
                             uint g [[thread_position_in_grid]])
{
    atomic_store_explicit(&low[g], 0.0f, memory_order_relaxed);
    atomic_fetch_add_explicit(total, float(n[g]), memory_order_relaxed);
    atomic_fetch_sub_explicit(&low[g], float(n[g]), memory_order_relaxed);
    sub[g] = atomic_load_explicit(&low[g], memory_order_relaxed);
    float e = 0.0f;
    bool ok = atomic_compare_exchange_weak_explicit(&low[g], &e, 2.0f, memory_order_relaxed, memory_order_relaxed);
    float old = atomic_exchange_explicit(&low[g], 5.0f, memory_order_relaxed);
    out[g] = (ok ? 1.0f : 0.0f) + e + old + atomic_load_explicit(&low[g], memory_order_relaxed);
}
