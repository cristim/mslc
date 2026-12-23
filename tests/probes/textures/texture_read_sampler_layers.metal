// EXPECT: valid
// DISASM: OpImageQuerySize %v3uint
// DISASM: OpImageQuerySizeLod %v3uint
// DISASM: OpImageQuerySize %uint
// DISASM: %int_n2147483648
// DISASM: %int_2147483647
// DISASM-MATCH: OpExtInst %v3int %[0-9]+ SClamp
// DISASM-MATCH: OpExtInst %int %[0-9]+ SClamp
// DISASM: OpImageRead
// DISASM: OpIAdd %v3int
// DISASM: OpImageFetch
//
// MSL 4.1 6.13 line 11395: clamp-to-edge does not apply to the face or the array index (12029, 12603); line 13581
// is the texture_buffer form.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d_array<uint, access::read_write> a [[texture(0)]], texturecube_array<uint, access::read> c [[texture(1)]],
	texture_buffer<uint, access::read> b [[texture(2)]], device uint* o [[buffer(0)]],
	uint3 id [[thread_position_in_grid]])
{
	constexpr sampler s(address::clamp_to_edge);
	o[id.x] = a.read(s, int2(id.xy), id.z, int2(1)).x + c.read(s, int2(id.xy), id.z, id.x).x + b.read(s, int(id.x) - 4).x;
}
