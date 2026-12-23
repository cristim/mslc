// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// DISASM-NOT: OpTypeImage %uint 2D 0 0 0 2 Unknown
// &t reaches a helper that only reads the texture: its copy takes the image the entry point declared.
#include <metal_stdlib>
using namespace metal;
uint rd(thread texture2d<uint, access::read_write>* p, uint2 g) { return p->read(g).x; }
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ t.atomic_fetch_add(g, 1u); o[g.x] = rd(&t, g); }
