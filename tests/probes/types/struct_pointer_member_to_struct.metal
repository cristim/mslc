// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %ulong %[0-9]+ Aligned 8
// DISASM-MATCH-CAPTURED: OpConvertUToPtr %_ptr_PhysicalStorageBuffer__struct_[0-9]+ $1
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 8
// MSL 2.13: a buffer's struct may point at a struct. The member is the 8-byte address, loaded and converted.
struct T { float a; };
struct S { device T *p; float q; };
kernel void struct_pointer_member_to_struct(device float *o [[buffer(0)]],
    constant S &s [[buffer(1)]], uint i [[thread_position_in_grid]])
{ o[i] = s.q + s.p->a + s.p[i].a; }
