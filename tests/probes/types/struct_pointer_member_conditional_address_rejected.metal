// EXPECT: error is & of something that is not a whole buffer or one of its elements
// The address of a member that is not an atomic is no pointer argument, in an arm as elsewhere.
struct S { float v; float w; };
void put(device float *p) { p[0] = 1.0; }
kernel void struct_pointer_member_conditional_address_rejected(device S &s [[buffer(0)]],
    uint i [[thread_position_in_grid]])
{ put(i > 1 ? &s.v : &s.w); }
