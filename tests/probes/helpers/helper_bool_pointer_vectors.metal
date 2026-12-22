// EXPECT: valid
// DISASM-MATCH: OpFunctionParameter %_ptr_PhysicalStorageBuffer__arr_uchar_uint_2
// DISASM-MATCH: OpFunctionParameter %_ptr_PhysicalStorageBuffer__arr_uchar_uint_3
// DISASM-MATCH: OpFunctionParameter %_ptr_PhysicalStorageBuffer__arr_uchar_uint_4
// DISASM-NO-MATCH: OpTypePointer PhysicalStorageBuffer %v[234]bool
// DISASM-MATCH: OpLoad %_arr_uchar_uint_2 %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpLoad %_arr_uchar_uint_3 %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpLoad %_arr_uchar_uint_4 %[0-9A-Za-z_]+ Aligned 4
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Aligned 2
// DISASM-MATCH: OpINotEqual %bool
// DISASM-MATCH: OpCompositeConstruct %_arr_uchar_uint_3
//
// MSL 4.1 sections 2.2 and 4: pointers to bool2, bool3 and bool4 as helper
// parameters, with whole-element and component reads and writes. A bool3 has the
// size and stride of a bool4 (#522).
#include <metal_stdlib>
using namespace metal;

static bool2 rd2(const device bool2* p, uint i) { return p[i]; }
static void wr2(device bool2* p, uint i)
{
	p[i].x = !p[i].y;
	p[i][1] = p[i][0];
	p->y = p->x;
	*p = !*p;
}
static bool rd3(constant bool3* p, uint i) { return p[i].z; }
static void wr3(device bool3* p, uint i)
{
	p[i] = !p[i];
	(p + 1)->z = true;
}
static void wr4(device bool4* p, uint i)
{
	p[i].wz = p[i].xy;
	p[i][i & 3u] = !p->x;
}

kernel void helper_bool_pointer_vectors(device bool2* a [[buffer(0)]],
                                        device bool3* b [[buffer(1)]],
                                        constant bool3* c [[buffer(2)]],
                                        device bool4* d [[buffer(3)]],
                                        device uint* o [[buffer(4)]],
                                        uint i [[thread_position_in_grid]])
{
	wr2(a, i);
	wr2(&a[1], i);
	wr3(b + 1, i);
	wr4(d, i);
	o[i] = uint(rd2(a, i).y) + uint(rd3(c, i)) * 2u;
}
