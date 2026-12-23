// EXPECT: error which is not the same element type
// A pointer member takes a pointer to its own pointee type only.
struct S { device float *p; };
kernel void struct_pointer_member_type_mismatch_rejected(device S &s [[buffer(0)]], device int *o [[buffer(1)]])
{ s.p = o; }
