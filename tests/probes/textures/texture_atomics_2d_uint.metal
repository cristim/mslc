// EXPECT: valid
// DISASM: OpTypeImage %uint 2D 0 0 0 2 R32ui
// DISASM: OpImageTexelPointer %_ptr_Image_uint
// DISASM-MATCH: OpAtomicOr %uint %[0-9]+ %uint_1 %uint_0
// DISASM-MATCH: OpAtomicAnd %uint
// DISASM-MATCH: OpAtomicIAdd %uint
// DISASM-MATCH: OpAtomicISub %uint
// DISASM-MATCH: OpAtomicXor %uint
// DISASM-MATCH: OpAtomicUMin %uint
// DISASM-MATCH: OpAtomicUMax %uint
// DISASM-MATCH: OpAtomicExchange %uint
// DISASM-MATCH: OpAtomicCompareExchange %uint
// DISASM-MATCH: OpAtomicLoad %uint
// DISASM-MATCH: OpAtomicStore
// REFLECT: "storage_format": "R32ui"
//
// An atomic reaches the image through OpImageTexelPointer, and Vulkan wants that image to be R32ui, so the
// texture an atomic is called on is declared with that format and the view bound to it has to match.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint* o [[buffer(0)]], uint2 id [[thread_position_in_grid]])
{
	uint4 a = t.atomic_fetch_or(id, uint4(1u));
	t.atomic_fetch_and(id, uint4(~2u));
	t.atomic_fetch_add(id, uint4(1u));
	t.atomic_fetch_sub(id, uint4(1u));
	t.atomic_fetch_xor(id, 3u);
	t.atomic_fetch_min(id, uint4(9u));
	t.atomic_fetch_max(id, uint4(a.x));
	uint4 old = t.atomic_exchange(id, uint4(4u));
	uint4 expected = old;
	bool done = t.atomic_compare_exchange_weak(ushort2(id), &expected, uint4(5u));
	t.atomic_store(uint4(2u), id);
	uint4 now = t.atomic_load(id);
	o[id.x] = a.x + expected.x + (done ? 1u : 0u) + now.x;
}
