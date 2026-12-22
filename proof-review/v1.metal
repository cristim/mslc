// EXPECT valid
// Padding and neighbours: element stride 8 for bfloat3, 6 for packed; one-lane stores use a ushort address, Aligned 2.
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat3* a [[buffer(0)]], device packed_bfloat3* p [[buffer(1)]], uint g [[thread_position_in_grid]]) {
    a[g].y = 2;
    a[g][g % 3] = p[g].z;
    p[g + 1][g % 3] += a[g].x;
    p[g].zx = a[g].xy;
    a[g + 1] = p[g];
}
