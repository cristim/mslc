// EXPECT valid (Apple); mslc may refuse with a clear error that known-issues.md lists: a reference to a pointee, and a choice of children
#include <metal_stdlib>
using namespace metal;
struct Node { float v; device Node *l; device Node *r; };
kernel void s13(device Node *n [[buffer(0)]])
{ device Node &c = *n->l; c.v = 1.0; device Node *p = n; p = p->v > 0 ? p->l : p->r; p->v = 2.0; }
