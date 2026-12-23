// EXPECT: error cannot assign to the pointer member "p", which is const
// The member itself is const, whatever it points at.
struct S { device float *const p; float v; };
kernel void struct_pointer_member_const_pointer_assign_rejected(device S *s [[buffer(0)]], device float *o [[buffer(1)]])
{ s->p = o; }
