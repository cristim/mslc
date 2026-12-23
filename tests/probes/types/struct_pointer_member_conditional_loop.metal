// EXPECT: valid
// DISASM-LOOP-MERGE-REACHED: yes
// DISASM-MATCH: OpPhi %ulong
// A branching conditional in a loop condition.
struct Node { float v; device Node *l; device Node *r; };
kernel void struct_pointer_member_conditional_loop(device Node *n [[buffer(0)]], device Node *e [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    device Node *p = n;
    while ((i > 1 ? p->l : p->r) != e) {
        p = p->l;
    }
    p->v = 1.0;
}
