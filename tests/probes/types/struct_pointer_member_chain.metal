// EXPECT: valid
// DISASM-CAPTURE: %(_struct_[0-9]+) = OpTypeStruct %float %ulong
// DISASM-MATCH-CAPTURED: OpDecorate %_runtimearr_$1 ArrayStride 16
// DISASM-MATCH-CAPTURED: OpMemberDecorate %$1 1 Offset 8
// DISASM-MATCH: OpAccessChain %_ptr_PhysicalStorageBuffer_ulong %[0-9]+ %uint_0(_[0-9]+)? %uint_0(_[0-9]+)? %uint_1(_[0-9]+)?
// DISASM-MATCH: OpLoad %ulong %[0-9]+ Aligned 8
// DISASM-MATCH: OpIMul %ulong %[0-9]+ %ulong_16
// DISASM-MATCH: OpStore %[0-9]+ %float_1(_[0-9]+)? Aligned 4
// MSL 2.13: a struct that points at itself, walked by ->, [i] and (*p). through the address in each element.
struct Node { float value; device Node *next; };
struct S { device Node *p; };
kernel void struct_pointer_member_chain(device Node *n [[buffer(0)]], constant S &s [[buffer(1)]],
    device float *o [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    n->next->value = 1.0;
    n[i].next->next->value += 2.0;
    o[i] = n->next->next->value + s.p[i].value + (*s.p).value + s.p[i].next->value;
    s.p[i].next->value = o[i];
}
