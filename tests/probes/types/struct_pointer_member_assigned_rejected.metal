// EXPECT: error only = applies to the pointer member "p"
// Stepping the pointer a struct holds is not lowered.
struct S { device float *p; };
kernel void struct_pointer_member_assigned_rejected(device S &s [[buffer(0)]])
{ s.p += 1; }
