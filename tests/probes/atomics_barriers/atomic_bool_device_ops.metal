// EXPECT: valid
// MSL 2.6 and 6.16.4.1 to 6.16.4.4: atomic_bool behind a device pointer is a 4-byte uint holding 0 or 1. A load,
// exchange or compare_exchange_weak gives a bool, and expected is written back as one.
// DISASM-MATCH: OpDecorate %_runtimearr_uint ArrayStride 4
// DISASM-NOT: OpTypeRuntimeArray %uchar
// DISASM-MATCH: OpSelect %uint %true %uint_1[_0-9]* %uint_0[_0-9]*
// DISASM-MATCH: OpAtomicStore %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]* %[0-9]+
// DISASM-CAPTURE: (%[0-9]+) = OpAtomicLoad %uint %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]*
// DISASM-CAPTURE: (%[0-9]+) = OpAtomicExchange %uint %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]*
// DISASM-CAPTURE: (%[0-9]+) = OpAtomicCompareExchange %uint %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]* %uint_0[_0-9]*
// DISASM-MATCH-CAPTURED: OpINotEqual %bool $1 %uint_0
// DISASM-MATCH-CAPTURED: OpINotEqual %bool $2 %uint_0
// DISASM-MATCH-CAPTURED: OpINotEqual %bool $3 %uint_0
// DISASM-MATCH-CAPTURED: OpIEqual %bool $3 %[0-9]+
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_device_ops(device atomic_bool* f [[buffer(0)]], device atomic<bool>* t [[buffer(1)]],
    device int* out [[buffer(2)]], uint g [[thread_position_in_grid]])
{
    bool a = atomic_load_explicit(&f[g], memory_order_relaxed);
    atomic_store_explicit(f + 1, true, memory_order_relaxed);
    bool b = atomic_exchange_explicit(t, true, memory_order_relaxed);
    bool expected = false;
    bool ok = atomic_compare_exchange_weak_explicit(&t[g], &expected, true,
        memory_order_relaxed, memory_order_relaxed);
    out[g] = (a ? 1 : 0) + (b ? 2 : 0) + (ok ? 4 : 0) + (expected ? 8 : 0);
}
