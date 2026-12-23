// EXPECT: valid
// DISASM-MATCH: OpFunctionCall
// Conditional selection between addresses of device struct members as a pointer argument.
struct S { float v; float w; };
void put(device float *p) { p[0] = 1.0; }
kernel void struct_pointer_member_conditional_address(device S &s [[buffer(0)]],
    uint i [[thread_position_in_grid]])
{ put(i > 1 ? &s.v : &s.w); }
