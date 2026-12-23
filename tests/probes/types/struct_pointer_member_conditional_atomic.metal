// EXPECT: valid
// DISASM: OpSelectionMerge
// DISASM-MATCH: OpPhi %ulong
// DISASM: OpAtomicIAdd %uint
// The address of one of two atomic members, chosen by a conditional.
struct S { atomic_uint n; };
void add(device atomic_uint *a) { atomic_fetch_add_explicit(a, 1u, memory_order_relaxed); }
kernel void struct_pointer_member_conditional_atomic(device S &s [[buffer(0)]], device S &t [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{ add(i > 1 ? &s.n : &t.n); }
