// EXPECT: valid
// DISASM: OpAtomicIAdd %uint
// DISASM-NOT: OpAtomicIAdd %int
// An element behind a pointer member is an atomic place, which chooses among atomic reference overloads.
struct S { device atomic_uint *n; };
void f(device atomic_uint &a) { atomic_fetch_add_explicit(&a, 1u, memory_order_relaxed); }
void f(device atomic_int &a) { atomic_fetch_add_explicit(&a, 1, memory_order_relaxed); }
kernel void struct_pointer_member_atomic_reference_overloads(constant S &s [[buffer(0)]],
    uint i [[thread_position_in_grid]])
{ f(s.n[i]); }
