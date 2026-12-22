// EXPECT error the second arm is const device, so the pointer the conditional gives cannot be stored through
#include <metal_stdlib>
using namespace metal;
struct Node { float v; device Node *next; };
kernel void s3(device Node *w [[buffer(0)]], const device Node *r [[buffer(1)]], uint i [[thread_position_in_grid]])
{ (i > 1 ? w : r)->next = w; }
