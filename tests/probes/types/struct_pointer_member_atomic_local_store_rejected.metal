// EXPECT: error a pointer to atomics is read and written only by the atomic_*_explicit functions
// Nor is an element of a pointer local taken from one.
struct S { device atomic_uint *n; };
kernel void struct_pointer_member_atomic_local_store_rejected(constant S &s [[buffer(0)]])
{ device atomic_uint *p = s.n; p[0] = 5; }
