// EXPECT: valid
// DISASM-MATCH: OpLoad %_ptr_PhysicalStorageBuffer__struct_[0-9]+ %[0-9]+ Aligned 8
// DISASM-MATCH: OpAtomicIAdd %uint
// DISASM-MATCH: OpAtomicLoad %int
// DISASM-MATCH: OpIMul %ulong %[0-9]+ %ulong_4
// MSL 2.13: a pointer member to atomics is the address the atomic functions take, as is, stepped or indexed.
struct S { device atomic_uint *n; device atomic_int *m; };
kernel void struct_pointer_member_atomic(constant S &s [[buffer(0)]], device int *o [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    atomic_fetch_add_explicit(s.n, 1u, memory_order_relaxed);
    atomic_fetch_add_explicit(&s.n[i], 1u, memory_order_relaxed);
    atomic_store_explicit(s.m + i, 2, memory_order_relaxed);
    device atomic_int *p = s.m;
    o[i] = atomic_load_explicit(p, memory_order_relaxed);
}
