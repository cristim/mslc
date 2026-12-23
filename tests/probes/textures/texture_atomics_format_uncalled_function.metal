// EXPECT: valid
// DISASM-NOT: R32ui
// REFLECT-NOT: "storage_format"
// counting::first runs an atomic and is never called; other::first only reads. A function that is not emitted
// has no effect on a texture's format.
#include <metal_stdlib>
using namespace metal;
namespace counting { uint first(texture2d<uint, access::read_write> t, uint2 g) { return t.atomic_fetch_add(g, 1u).x; } }
namespace other { uint4 first(texture2d<uint, access::read_write> t, uint2 g) { return t.read(g); } }
kernel void k(texture2d<uint, access::read_write> plain [[texture(0)]], device uint4* o [[buffer(0)]], uint2 g [[thread_position_in_grid]])
{ o[g.x] = other::first(plain, g); }
