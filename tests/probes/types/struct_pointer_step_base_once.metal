// EXPECT: valid
// DISASM-MATCH: OpIAdd %ulong
// DISASM-NO-MATCH: OpIAdd %ulong.*OpIAdd %ulong
// (p++)->a[g(0)] steps p once, though g is first emitted while the index is.
struct Node { float a[4]; };
auto g(int x) { int y = x; return y + 1; }
kernel void struct_pointer_step_base_once(device Node *n [[buffer(0)]], device float *o [[buffer(1)]])
{
    device Node *p = n;
    o[0] = (p++)->a[g(0)];
}
