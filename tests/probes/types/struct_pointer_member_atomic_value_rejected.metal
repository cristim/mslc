// EXPECT: error cannot be used as an ordinary value or place; use the atomic functions
// An element of a pointer member to atomics is not an ordinary value.
struct S { device atomic_uint *n; };
kernel void struct_pointer_member_atomic_value_rejected(constant S &s [[buffer(0)]], device uint *o [[buffer(1)]])
{ o[0] = s.n[0]; }
