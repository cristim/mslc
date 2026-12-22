// EXPECT valid tree walk; self, sibling and array members behind pointers; packed, matrix column, bool and vector members
#include <metal_stdlib>
using namespace metal;
struct Node { packed_float3 pk; bool flag; float4x4 m; float3 v; float arr[3]; device Node *l; const device Node *r; };
kernel void s1(device Node *n [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    n->l->pk = float3(1.0);
    n->l->pk.y = 2.0;
    n->l->m[1].x = n->r->m[2][3];
    n->l->v.zx = n->r->l->v.xy;
    n->l->arr[i] += n->l->l->arr[2];
    n->l->flag = !n->r->flag;
    (*n->l).v = n[i].r->v;
}
