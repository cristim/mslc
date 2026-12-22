// EXPECT: valid
// MSL 2.6 (atomic<bool>, atomic_bool) and 6.16.4.1 to 6.16.4.4: store, load, exchange and compare_exchange_weak.
// SPIR-V has no atomic on OpTypeBool, so the threadgroup atomic is a uint holding 0 or 1.
// DISASM-MATCH: OpSelect %uint %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-MATCH: OpAtomicStore %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-MATCH: OpAtomicLoad %uint %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-MATCH: OpAtomicExchange %uint %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-MATCH: OpAtomicCompareExchange %uint %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_0(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-MATCH: OpINotEqual %bool %[A-Za-z0-9_]+ %uint_0(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_threadgroup(device uint* out [[buffer(0)]], uint l [[thread_index_in_threadgroup]])
{
    threadgroup atomic_bool one;
    threadgroup metal::atomic<bool> many[4];
    atomic_store_explicit(&one, l == 0u, memory_order_relaxed);
    atomic_store_explicit(&many[l & 3u], 5, memory_order_relaxed);
    bool a = atomic_load_explicit(&one, memory_order_relaxed);
    bool b = atomic_exchange_explicit(&many[l & 3u], false, memory_order_relaxed);
    bool expected = false;
    bool ok = atomic_compare_exchange_weak_explicit(&many[l & 3u], &expected, true,
        memory_order_relaxed, memory_order_relaxed);
    out[l] = (a ? 1u : 0u) + (b ? 2u : 0u) + (ok ? 4u : 0u) + (expected ? 8u : 0u);
}
