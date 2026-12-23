// EXPECT: error the pointer member "p" is used as a value in a form mslc does not lower
// A pointer member's address as an integer is not lowered.
struct S { device float *p; };
kernel void struct_pointer_member_as_value_rejected(constant S &s [[buffer(0)]], device float *o [[buffer(1)]])
{ o[0] = float(ulong(s.p)); }
