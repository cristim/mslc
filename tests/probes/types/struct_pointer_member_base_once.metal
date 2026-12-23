// EXPECT: valid
// DISASM-MATCH: OpLoad %ulong
// DISASM-NO-MATCH: OpLoad %ulong.*OpLoad %ulong
// The first call of an auto function, in the index, must not load the pointer member of the base again,
// which would use i++'s second value.
struct Node { float a[4]; device Node *next; };
auto g(int x) { int y = x; return y + 1; }
kernel void struct_pointer_member_base_once(device Node *n [[buffer(0)]], device float *o [[buffer(1)]])
{
    int i = 0;
    o[0] = n[i++].next->a[g(0)];
}
