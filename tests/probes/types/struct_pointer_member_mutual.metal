// EXPECT: valid
// DISASM-MATCH: %_struct_[0-9]+ = OpTypeStruct %ulong %float
// DISASM-MATCH: OpLoad %ulong %[0-9]+ Aligned 8
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer__struct_[0-9]+ %[0-9]+
// DISASM-NOT: OpTypeForwardPointer
// Two structs that point at each other, through a reference parameter.
struct B;
struct A { device B *b; float x; };
struct B { device A *a; float y; };
kernel void struct_pointer_member_mutual(device A &n [[buffer(0)]], device float *o [[buffer(1)]])
{
    o[0] = n.b->a->x + n.b->a->b->y;
    n.b->y = o[0];
}
