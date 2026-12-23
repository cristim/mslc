// EXPECT: valid
// DISASM-MATCH: OpLoad %ulong %[0-9]+ Aligned 8
// DISASM-MATCH: OpConvertUToPtr %_ptr_PhysicalStorageBuffer__struct_[0-9]+ %[0-9]+
// MSL 2.13: a flattened argument buffer's pointer member to a struct is followed as a buffer struct's is.
#include <metal_stdlib>
using namespace metal;
struct Node { float v; device Node *next; };
struct Args { texture2d<float> t; device Node *nodes; };
struct Plain { device Node *n; };
float second(device Node *n) { return n->next->v; }
kernel void pointer_to_struct_member(constant Args &a [[buffer(0)]], device Plain &d [[buffer(1)]],
    device float *o [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    a.nodes->next->v = a.nodes[i].v + a.t.read(uint2(i)).x;
    o[i] = second(a.nodes) + a.nodes->next->next->v;
    d.n = a.nodes;
}
