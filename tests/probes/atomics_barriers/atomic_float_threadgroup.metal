// EXPECT: valid
// MSL 6.16.4.3 to 6.16.4.5: exchange, compare_exchange_weak, fetch_add and fetch_sub on a threadgroup
// atomic_float (add and sub are Metal 4.1; load and store are for device memory only). The threadgroup atomic is the float's bits in a uint and
// add and sub are compare-exchange loops, so no float atomic feature is declared.
// DISASM-NOT: AtomicFloat32AddEXT
// DISASM-NOT: OpAtomicFAddEXT
// DISASM-NOT: _ptr_Workgroup_float
// DISASM: OpFNegate %float
// DISASM-NOT: OpFUnordEqual
// DISASM: OpLoopMerge
// DISASM-MATCH: OpAtomicExchange %uint %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-MATCH: OpAtomicCompareExchange %uint %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_0(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-MATCH: OpFAdd %float
#include <metal_stdlib>
using namespace metal;
kernel void atomic_float_threadgroup(device float* out [[buffer(0)]], uint l [[thread_index_in_threadgroup]])
{
    threadgroup atomic_float a;
    threadgroup atomic<float> many[4];
    atomic_exchange_explicit(&a, 1.5f, memory_order_relaxed);
    float x = atomic_fetch_add_explicit(&a, 2.0f, memory_order_relaxed);
    float y = atomic_fetch_sub_explicit(&many[l & 3u], 1.0f, memory_order_relaxed);
    float z = atomic_exchange_explicit(&a, 3.0f, memory_order_relaxed);
    float e = 3.0f;
    bool ok = atomic_compare_exchange_weak_explicit(&a, &e, 4.0f, memory_order_relaxed, memory_order_relaxed);
    out[l] = x + y + z + e + (ok ? 1.0f : 0.0f) + atomic_fetch_add_explicit(&a, 0.0f, memory_order_relaxed);
}
