// EXPECT: error atomic_fetch_add_explicit changes the atomic, and this pointer is to const
// A pointer member to const atomics only loads.
struct S { const device atomic_uint *n; };
kernel void struct_pointer_member_const_atomic_rejected(constant S &s [[buffer(0)]])
{ atomic_fetch_add_explicit(s.n, 1u, memory_order_relaxed); }
