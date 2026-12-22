// EXPECT valid (or a compile error, never invalid SPIR-V): atomic texture passed as *p to a helper that only reads it
#include <metal_stdlib>
using namespace metal;
uint rd(texture2d<uint, access::read_write> t, uint2 g) { return t.read(g).x; }
uint via(thread texture2d<uint, access::read_write>* p, uint2 g) { return rd(*p, g); }
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ t.atomic_fetch_add(g, 1u); thread texture2d<uint, access::read_write>* q = &t; o[g.x] = rd(*q, g) + via(q, g); }
