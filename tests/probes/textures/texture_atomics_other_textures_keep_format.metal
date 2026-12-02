// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// DISASM: OpTypeImage %uint 2D 0 0 0 2 Unknown
// Only the texture an atomic is called on takes the one-channel format; a read_write texture beside it keeps the
// format the host chose.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> counted [[texture(0)]], texture2d<uint, access::read_write> plain [[texture(1)]],
	uint2 id [[thread_position_in_grid]])
{
	plain.write(counted.atomic_fetch_add(id, uint4(1u)), id);
}
