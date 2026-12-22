// EXPECT valid (Apple); mslc may refuse with a clear error that known-issues.md lists: a buffer struct nesting structs with pointers
#include <metal_stdlib>
using namespace metal;
struct Node { float v; device Node *next; };
struct Outer { Node root; Node more[2]; float w; };
kernel void s12(device Outer &s [[buffer(0)]])
{ s.root.next->v = s.w; s.more[1].next->v = 1.0; }
