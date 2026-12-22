// EXPECT error a const device pointer member does not convert to a device pointer
#include <metal_stdlib>
using namespace metal;
struct Node { float v; const device Node *next; };
void put(device Node *n) { n->v = 1.0; }
kernel void s7(device Node *n [[buffer(0)]])
{ put(n->next); }
