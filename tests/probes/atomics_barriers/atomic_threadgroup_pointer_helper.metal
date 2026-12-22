// EXPECT: valid
// DISASM: OpAtomicIAdd
// DISASM-NOT: OpCopyMemory
// DISASM-NO-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Aligned
// DISASM-NO-MATCH: OpFunctionParameter %_ptr_Workgroup
//
// MSL 2.6, 4.4: a helper takes a threadgroup atomic pointer or reference to a whole variable, a whole array or
// one element of it. It names the module's Workgroup variable itself (nothing is copied and no Workgroup
// pointer is passed), and an element is an int offset. Nested helpers and local pointers do the same.
#include <metal_stdlib>
using namespace metal;
void bump(threadgroup atomic_uint* a) { atomic_fetch_add_explicit(a, 1u, memory_order_relaxed); }
void second(threadgroup atomic_uint* a) { bump(a + 1); bump(&a[2]); atomic_fetch_add_explicit(&a[3], 1u, memory_order_relaxed); }
void by_reference(threadgroup atomic_uint& a) { bump(&a); atomic_fetch_add_explicit(&a, 1u, memory_order_relaxed); }
kernel void atomic_threadgroup_pointer_helper(device uint* out [[buffer(0)]], uint l [[thread_index_in_threadgroup]])
{
    threadgroup atomic_uint total;
    threadgroup atomic_uint other;
    threadgroup atomic_uint bins[8];
    bump(&total);
    bump(&other);
    bump(bins);
    bump(&bins[l & 3u]);
    second(bins);
    second(&bins[4]);
    by_reference(total);
    by_reference(bins[1]);
    threadgroup atomic_uint* q = &bins[2];
    bump(q);
    bump(q + l);
    atomic_fetch_add_explicit(q, 1u, memory_order_relaxed);
    threadgroup atomic_uint* s = &total;
    bump(s);
    threadgroup atomic_uint& r = bins[5];
    bump(&r);
    atomic_fetch_add_explicit(&r, 1u, memory_order_relaxed);
    by_reference(r);
    out[l] = atomic_load_explicit(q, memory_order_relaxed) + atomic_load_explicit(s, memory_order_relaxed);
}
