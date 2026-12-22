// EXPECT valid, t is R32ui in count and Unknown in show and look; the helper has one copy per format and stage
#include <metal_stdlib>
using namespace metal;
uint4 look(texture2d<uint, access::read_write> t, uint2 g) { return t.read(g); }
kernel void count(texture2d<uint, access::read_write> t [[texture(0)]], device uint4* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ t.atomic_fetch_add(g, 1u); o[g.x] = look(t, g); }
kernel void show(texture2d<uint, access::read_write> t [[texture(0)]], device uint4* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ o[g.x] = look(t, g); }
fragment float4 frag(float4 p [[position]], texture2d<uint, access::read_write> t [[texture(0)]]) { return float4(look(t, uint2(p.xy))); }
