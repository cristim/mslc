// EXPECT: valid; vertex index 0 at 64, fragment index 0 at 96, two separate blocks, one per entry point
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
vertex V v(texture2d<uint, access::read_write> t [[texture(0)]]) { V o; o.p = float4(t.get_num_mip_levels()); return o; }
fragment float4 f(V i [[stage_in]], texture2d<uint, access::read_write> t [[texture(0)]]) { return float4(t.get_num_mip_levels()); }
