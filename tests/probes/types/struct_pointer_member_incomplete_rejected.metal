// EXPECT: error a pointer to "Opaque", which is not a complete struct, cannot be used
// A struct that is only declared may be pointed at by a member, but the pointer has no layout to use.
struct Opaque;
struct S { device Opaque *o; };
kernel void struct_pointer_member_incomplete_rejected(constant S &s [[buffer(0)]])
{ auto p = s.o; }
