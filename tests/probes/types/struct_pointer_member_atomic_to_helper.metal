// EXPECT: valid
// DISASM: OpAtomicIAdd %uint
// DISASM: OpAtomicISub %uint
// DISASM: OpFunctionCall
// MSL 2.13, 6.16: a pointer member to atomics, or an element behind it, is a helper's atomic pointer or reference.
#include <metal_stdlib>
using namespace metal;
struct S { device atomic_uint *n; };
void add(device atomic_uint *a) { atomic_fetch_add_explicit(a, 1u, memory_order_relaxed); }
void take(device atomic_uint &a) { atomic_fetch_sub_explicit(&a, 1u, memory_order_relaxed); }
kernel void struct_pointer_member_atomic_to_helper(constant S &s [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    add(s.n);
    add(&s.n[i]);
    add(s.n + i);
    take(s.n[i]);
}
