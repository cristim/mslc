// EXPECT: valid
// DISASM: OpAtomicIAdd %uint
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer__struct_[0-9]+ %[0-9]+
// An atomic member of the struct a pointer member points at.
struct C { atomic_uint n; };
struct S { device C *c; };
kernel void struct_pointer_member_struct_atomic(constant S &s [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    atomic_fetch_add_explicit(&s.c->n, 1u, memory_order_relaxed);
    atomic_fetch_add_explicit(&s.c[i].n, 1u, memory_order_relaxed);
}
