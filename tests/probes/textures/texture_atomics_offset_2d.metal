// EXPECT: valid
// DISASM: OpTypeImage %int 2D 0 0 0 2 R32i
// DISASM-CAPTURE: (%[0-9]+) = OpIAdd %v2uint %[0-9]+ %[0-9]+[^ 0-9]
// DISASM-MATCH-CAPTURED: OpImageTexelPointer %_ptr_Image_int %[A-Za-z0-9_]+ $1 %uint_0[_0-9]*
// DISASM: OpAtomicSMin %int
// DISASM-MATCH: OpAtomicCompareExchange %int %[0-9]+ [^ ]+ [^ ]+ [^ ]+ %int_5[_0-9]* %[0-9]+
// DISASM: OpAtomicStore
//
// MSL 4.1 6.13 lines 11391 to 11399 and 11883 to 11952: the int offset is added to the int coordinate.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<int, access::read_write> t [[texture(0)]], device int* o [[buffer(0)]],
	uint2 id [[thread_position_in_grid]])
{
	int2 at = int2(id);
	int4 a = t.atomic_fetch_min(at, int2(-1, 1), int4(-1));
	int4 expected = a;
	bool done = t.atomic_compare_exchange_weak(at, at, &expected, 5);
	t.atomic_store(int4(2), at, int2(7, -8));
	t.atomic_exchange(at, int2(0), 4);
	o[id.x] = t.atomic_load(at, int2(1)).x + expected.x + (done ? 1 : 0);
}
