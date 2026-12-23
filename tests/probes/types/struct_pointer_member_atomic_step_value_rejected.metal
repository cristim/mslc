// EXPECT: error a pointer to atomics is read and written only by the atomic_*_explicit functions
// An element of a stepped atomic pointer member is not an ordinary value.
struct S { device atomic_uint *n; };
kernel void struct_pointer_member_atomic_step_value_rejected(constant S &s [[buffer(0)]], device uint *o [[buffer(1)]])
{ o[0] = (s.n + 1)[0]; }
