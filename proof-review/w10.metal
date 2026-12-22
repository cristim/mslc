// EXPECT valid (FLAG: --storage-mip-counts): the block is declared after the helpers that read the flags in it, flags and count in one block
#include <metal_stdlib>
using namespace metal;
void put(texture2d<float, access::write> t) { t.write(float4(0.5), uint2(0)); }
kernel void k(texture2d<float, access::write> a [[texture(4)]], device uint* o [[buffer(0)]]) { put(a); o[0] = a.get_num_mip_levels(); }
