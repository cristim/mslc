// EXPECT: valid
// DISASM-MATCH: OpStore %[0-9]+ %[0-9]+ Aligned 8
// DISASM-MATCH: OpBitcast %_ptr_PhysicalStorageBuffer__struct_[0-9]+ %[0-9]+
// DISASM-MATCH: OpConvertPtrToU %ulong %[0-9]+
// MSL 2.13.1: one struct's pointer member is assigned another's, a buffer, or a step from either.
struct Node { float v; device Node *next; };
struct F { device float *p; device Node *n; };
kernel void struct_pointer_member_copy(constant F &s [[buffer(0)]], device F &d [[buffer(1)]],
    device float *o [[buffer(2)]], device Node *nodes [[buffer(3)]])
{
    d.p = s.p;
    d.p = o + 1;
    d.n = s.n->next;
    nodes->next->next = nodes;
}
