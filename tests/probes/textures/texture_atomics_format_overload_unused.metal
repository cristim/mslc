// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// DISASM: OpTypeImage %uint 2D 0 0 0 2 Unknown
// REFLECT-NOT: "storage_format": "R32ui", "texture_access": "ReadWrite", "param_index": 0
// Only the other overload of tally runs an atomic: plain keeps the format it has without one.
#include <metal_stdlib>
using namespace metal;
uint tally(texture2d<uint, access::read_write> t, uint2 g) { return t.atomic_fetch_add(g, 1u).x; }
uint4 tally(texture2d<uint, access::read_write> t, uint2 g, uint scale) { return t.read(g) * scale; }
kernel void k(texture2d<uint, access::read_write> plain [[texture(0)]], texture2d<uint, access::read_write> counted [[texture(1)]], device uint4* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ o[g.x] = tally(plain, g, 2u) + tally(counted, g); }
