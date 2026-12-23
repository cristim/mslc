// EXPECT: valid
// DISASM-MATCH: OpPhi %ulong .*OpPhi %ulong
// A conditional inside an arm ends that arm in the inner merge block, which the outer phi has to name.
struct Node { float v; device Node *l; device Node *r; };
kernel void struct_pointer_member_conditional_nested(device Node *n [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    device Node *p = n;
    p = i > 2 ? p->l : i > 1 ? p->r : p->l->r;
    p->v = 1.0;
}
