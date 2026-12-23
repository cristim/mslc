// EXPECT: valid
// DISASM: OpTypeImage %uint Cube 0 1 0 2 R32ui
// DISASM-NOT: OpTypeImage %uint Cube 0 1 0 2 Unknown
// A cube array atomic in a helper, beside a member function that only reads the same texture.
#include <metal_stdlib>
using namespace metal;
struct S { uint by; uint go(texturecube_array<uint, access::read_write> t, uint3 g) { return t.read(g.xy, g.z, 1u).x + by; } };
uint hit(texturecube_array<uint, access::read_write> t, uint3 g) { return t.atomic_exchange(ushort2(g.xy), ushort(g.z), ushort(1), 7).x; }
kernel void k(texturecube_array<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint3 g [[thread_position_in_grid]])
{ t.write(uint4(1u), g.xy, g.z, 0u); S s { 2u }; o[g.x] = hit(t, g) + s.go(t, g); }
