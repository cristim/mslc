// EXPECT: error cannot assign to the pointer member "p" of a struct in the constant address space or declared const
// The pointer itself is in constant memory, whatever it points at.
struct S { device float *p; };
kernel void struct_pointer_member_constant_assign_rejected(constant S &s [[buffer(0)]], device float *o [[buffer(1)]])
{ s.p = o; }
