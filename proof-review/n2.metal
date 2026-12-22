// EXPECT valid exactly one step of i per statement (the address and the value each use the first value of i)
#include <metal_stdlib>
using namespace metal;
struct Node { float v; float a[4]; device Node *next; };
auto g(int x) { int y = x; return y + 1; }
kernel void s2(device Node *n [[buffer(0)]], device float *o [[buffer(1)]])
{
    int i = 0;
    n[i++].next->v += 1.0;
    n[i++].next->next->v = 2.0;
    o[0] = n[i++].next->a[g(0)];
    o[1] = float(i);
}
