// EXPECT: valid
// DISASM: OpTypeImage %int Cube 0 0 0 2 R32i
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeConstruct %v3uint %[0-9]+ %[0-9]+[^ 0-9]
// DISASM-MATCH-CAPTURED: OpImageTexelPointer %_ptr_Image_int %[A-Za-z0-9_]+ $1 %uint_0[_0-9]*
// DISASM: OpAtomicSMin %int
// DISASM: OpAtomicSMax %int
// DISASM-MATCH: OpAtomicCompareExchange %int %[0-9]+ [^ ]+ [^ ]+ [^ ]+ %int_5[_0-9]* %[0-9]+
// DISASM: OpAtomicLoad %int
// DISASM: OpAtomicStore
// REFLECT: "storage_format": "R32i"
//
// MSL 4.1 6.13 line 11303 and 6.13.6 lines 12509 to 12545: cube texture atomics take (coord, face), and the
// texel is (x, y, face), as for write().
#include <metal_stdlib>
using namespace metal;
kernel void k(texturecube<int, access::read_write> t [[texture(0)]], device int* o [[buffer(0)]],
	uint3 id [[thread_position_in_grid]])
{
	int4 a = t.atomic_fetch_min(id.xy, id.z, int4(-1));
	t.atomic_fetch_max(ushort2(id.xy), id.z, 3);
	int4 expected = a;
	bool done = t.atomic_compare_exchange_weak(id.xy, id.z, &expected, 5);
	t.atomic_store(int4(2), id.xy, id.z);
	o[id.x] = t.atomic_load(id.xy, id.z).x + expected.x + (done ? 1 : 0);
}
