// EXPECT: valid
// DISASM: OpSelectionMerge
// DISASM-MATCH: OpPhi %ulong
// DISASM-NOT: OpSelect %ulong
// A walk down a tree: the child not chosen is not loaded.
struct Node { float v; device Node *l; device Node *r; };
kernel void struct_pointer_member_conditional(device Node *n [[buffer(0)]])
{
    device Node *p = n;
    p = p->v > 0 ? p->l : p->r;
    p->v = 2.0;
}
