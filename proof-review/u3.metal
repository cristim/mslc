// EXPECT valid, plain is OpTypeImage ... Unknown and has no storage_format: only the other overload of tally runs an atomic
#include <metal_stdlib>
using namespace metal;
uint tally(texture2d<uint, access::read_write> t, uint2 g) { return t.atomic_fetch_add(g, 1u).x; }
uint4 tally(texture2d<uint, access::read_write> t, uint2 g, uint scale) { return t.read(g) * scale; }
kernel void k(texture2d<uint, access::read_write> plain [[texture(0)]], texture2d<uint, access::read_write> counted [[texture(1)]], device uint4* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ o[g.x] = tally(plain, g, 2u) + tally(counted, g); }
