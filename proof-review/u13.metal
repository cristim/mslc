// EXPECT valid; ALSO after the merge with fix/514: a colour write in a helper called first without, then with an atomic texture (flag parameters must not double)
#include <metal_stdlib>
using namespace metal;
void put(texture2d<uint, access::read_write> t, texture2d<float, access::write> c, uint2 g) { c.write(float4(float(t.read(g).x)), g); }
kernel void k(texture2d<uint, access::read_write> p [[texture(0)]], texture2d<uint, access::read_write> a [[texture(1)]], texture2d<float, access::write> c [[texture(2)]], uint2 g [[thread_position_in_grid]])
{ put(p, c, g); a.atomic_fetch_add(g, 1u); put(a, c, g); }
