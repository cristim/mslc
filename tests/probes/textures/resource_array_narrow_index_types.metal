// EXPECT: valid
// ushort, uchar, long and bool indices.
// DISASM: OpCapability SampledImageArrayNonUniformIndexing
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 2> t, uint g [[thread_position_in_grid]]) {
    ushort a = g & 1;
    uchar b = g & 1;
    long l = g & 1;
    bool z = g & 1;
    o[0] = t[a].read(uint2(0)).x + t[b].read(uint2(0)).x + t[l].read(uint2(0)).x + t[z].read(uint2(0)).x;
}
