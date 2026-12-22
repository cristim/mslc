// EXPECT: valid
// A threadgroup atomic_float behind a [[threadgroup(n)]] argument, a pointer local, and helper pointer and
// reference parameters, beside atomic_uint overloads, which have the same storage type and must stay apart.
// DISASM-NOT: _ptr_Workgroup_float
// DISASM-NOT: OpAtomicFAddEXT
// DISASM: OpLoopMerge
// REFLECT: "element_size": 4
#include <metal_stdlib>
using namespace metal;
float add(threadgroup atomic_float* p) { return atomic_fetch_add_explicit(p, 1.0f, memory_order_relaxed); }
uint add(threadgroup atomic_uint* p) { return atomic_fetch_add_explicit(p, 1u, memory_order_relaxed); }
float get(threadgroup atomic_float& r) { return atomic_fetch_add_explicit(&r, 0.0f, memory_order_relaxed); }
uint get(threadgroup atomic_uint& r) { return atomic_load_explicit(&r, memory_order_relaxed); }
kernel void atomic_float_threadgroup_pointers(device float* out [[buffer(0)]],
    threadgroup atomic_float* arg [[threadgroup(0)]], uint l [[thread_index_in_threadgroup]])
{
    threadgroup atomic_float local[4];
    threadgroup atomic_uint counts[4];
    threadgroup atomic_float* p = &local[1];
    float a = add(arg) + add(&arg[l]) + add(p) + add(local) + float(add(counts));
    out[l] = a + get(local[1]) + get(arg[l]) + float(get(counts[0]))
        + atomic_fetch_add_explicit(p, 0.0f, memory_order_relaxed) + atomic_exchange_explicit(arg + 1, 0.0f, memory_order_relaxed);
}
