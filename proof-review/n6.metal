// EXPECT valid a buffer to buffer copy of a struct with pointer members (master takes it for scalar pointees)
#include <metal_stdlib>
using namespace metal;
struct Node { float v; device Node *next; device float *p; };
kernel void s6(device Node *d [[buffer(0)]], const device Node *s [[buffer(1)]], uint i [[thread_position_in_grid]])
{ d[i] = s[i]; *d->next = *s->next; }
