// EXPECT: valid; index types ushort, uchar, long, bool, and depth, cube and multisampled elements with queries
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<depth2d<float>, 2> d, array<texturecube<float>, 2> c, array<texture2d_ms<float>, 2> m,
              array<texture2d<float, access::read_write>, 2> w, array<sampler, 2> s, uint g [[thread_position_in_grid]]) {
    ushort a = g & 1; uchar b = g & 1; long l = g & 1; bool z = g & 1;
    o[0] = d[a].sample(s[z], float2(0)) + c[b].sample(s[l], float3(1)).x + m[l].read(uint2(0), 0).x + w[z].get_width() + m[a].get_num_samples();
    w[b].write(w[a].read(uint2(0)), uint2(1));
}
