// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// DISASM: OpTypeImage %uint 2D 0 0 0 2 Unknown
//
// An atomic texture passed to a helper that only reads it, and to the same helper beside one with no atomic:
// the format is part of the image type, so the helper is emitted once for each. master wrote a module that
// spirv-val refuses for the first call.
#include <metal_stdlib>
using namespace metal;
uint first(texture2d<uint, access::read_write> t) { return t.read(uint2(0u)).x; }
kernel void k(texture2d<uint, access::read_write> plain [[texture(0)]],
	texture2d<uint, access::read_write> counted [[texture(1)]], device uint* o [[buffer(0)]])
{
	o[0] = first(plain);
	counted.atomic_fetch_add(uint2(0u), 1u);
	o[1] = first(counted);
}
