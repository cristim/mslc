// EXPECT: valid
// MSL 6.16.4.3 and 6.16.4.4: exchange takes every order but seq_cst, compare_exchange_weak a success and a
// failure order. SPIR-V does not allow a failure order stronger than the success one, so an acquire failure
// makes a relaxed success acquire (66) and a release success acq_rel (72).
// DISASM-MATCH: OpAtomicExchange %uint %[A-Za-z0-9_]+ %uint_1 %uint_66
// DISASM-MATCH: OpAtomicExchange %uint %[A-Za-z0-9_]+ %uint_1 %uint_68
// DISASM-MATCH: OpAtomicExchange %uint %[A-Za-z0-9_]+ %uint_1 %uint_72
// DISASM-MATCH: OpAtomicCompareExchange %uint %[A-Za-z0-9_]+ %uint_1 %uint_72 %uint_66
// DISASM-MATCH: OpAtomicCompareExchange %uint %[A-Za-z0-9_]+ %uint_1 %uint_66 %uint_66
// DISASM-MATCH: OpAtomicCompareExchange %uint %[A-Za-z0-9_]+ %uint_1 %uint_68 %uint_0
// DISASM-MATCH: OpAtomicCompareExchange %uint %[A-Za-z0-9_]+ %uint_1 %uint_2376 %uint_2370
// DISASM-MATCH: OpAtomicCompareExchange %uint %[A-Za-z0-9_]+ %uint_1 %uint_0 %uint_0
#include <metal_stdlib>
using namespace metal;
kernel void atomic_order_exchange_semantics(device atomic_uint* d [[buffer(0)]], device uint* out [[buffer(1)]])
{
    out[0] = atomic_exchange_explicit(d, 1u, memory_order_acquire, mem_flags::mem_device);
    out[1] = atomic_exchange_explicit(d, 2u, memory_order_release, mem_flags::mem_device);
    out[2] = atomic_exchange_explicit(d, 3u, memory_order_acq_rel, mem_flags::mem_device);
    uint e = 0u;
    atomic_compare_exchange_weak_explicit(d, &e, 1u, memory_order_acq_rel, memory_order_acquire,
        mem_flags::mem_device);
    atomic_compare_exchange_weak_explicit(d, &e, 2u, memory_order_relaxed, memory_order_acquire,
        mem_flags::mem_device);
    atomic_compare_exchange_weak_explicit(d, &e, 3u, memory_order_release, memory_order_relaxed,
        mem_flags::mem_device);
    atomic_compare_exchange_weak_explicit(d, &e, 4u, memory_order_release, memory_order_acquire);
    atomic_compare_exchange_weak_explicit(d, &e, 5u, memory_order_relaxed, memory_order_relaxed);
    out[3] = e;
}
