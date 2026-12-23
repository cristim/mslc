// EXPECT: valid
// A device atomic_float's load, store and exchange carry their order (acquire 2, release 4, acq_rel 8) with the
// memory of mem_flags, or all of it (2368) without, on the float's bits (MSL 6.16.4.1 to 6.16.4.4).
// DISASM-MATCH: OpAtomicLoad %uint %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_2370(_[0-9]+)?
// DISASM-MATCH: OpAtomicExchange %uint %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_2376(_[0-9]+)?
// DISASM-MATCH: OpAtomicStore %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_2372(_[0-9]+)?
// DISASM-MATCH: OpAtomicStore %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_2052(_[0-9]+)?
// DISASM-MATCH: OpAtomicCompareExchange %uint %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_2370(_[0-9]+)? %uint_2370(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
fragment float4 q10(device atomic_uint* d [[buffer(0)]], device atomic_float* f [[buffer(1)]]) {
    atomic_store_explicit(d, 1u, memory_order_release);
    float a = atomic_exchange_explicit(f, 1.0f, memory_order_acq_rel);
    float b = atomic_load_explicit(f, memory_order_acquire); float e = b;
    atomic_compare_exchange_weak_explicit(f, &e, a, memory_order_relaxed, memory_order_acquire);
    atomic_store_explicit(f, e, memory_order_release, mem_flags::mem_texture);
    atomic_store_explicit(f, a, memory_order_release);
    return float4(a, b, e, 1.0f);
}
