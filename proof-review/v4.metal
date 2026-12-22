// EXPECT valid
// The index of a compound assignment is evaluated once: one call of next per statement.
#include <metal_stdlib>
using namespace metal;
int next(thread int& i) { i += 1; return i; }
kernel void k(device bfloat3* a [[buffer(0)]], device int* o [[buffer(1)]]) {
    int i = 0;
    bfloat3 v = a[0];
    v[next(i)] += 1;
    a[next(i)] += v;
    a[next(i)].zx *= v.xy;
    o[0] = i;
}
