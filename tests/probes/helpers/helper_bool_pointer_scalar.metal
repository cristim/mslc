// EXPECT: valid
// DISASM-MATCH: OpFunctionParameter %_ptr_PhysicalStorageBuffer_uchar
// DISASM-NO-MATCH: OpTypePointer PhysicalStorageBuffer %bool
// DISASM-MATCH: OpLoad %uchar %[0-9A-Za-z_]+ Aligned 1
// DISASM-MATCH: OpINotEqual %bool
// DISASM-MATCH: OpSelect %uchar
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Aligned 1
//
// MSL 4.1 sections 2.1 and 4: a device or constant pointer to bool is a helper
// parameter. The buffer holds bytes, so the parameter points at a byte and the
// helper's loads and stores convert (#522).
#include <metal_stdlib>
using namespace metal;

static bool rd(device const bool* p, uint i) { return p[i]; }
static bool rc(constant bool* p) { return *p; }
static void flip(device bool* p, uint i) { p[i] = !p[i]; *p = !*p; }

kernel void helper_bool_pointer_scalar(device bool* a [[buffer(0)]],
                                       const device bool* b [[buffer(1)]],
                                       constant bool* c [[buffer(2)]],
                                       device uint* o [[buffer(3)]],
                                       uint i [[thread_position_in_grid]])
{
	flip(a, i);
	flip(&a[1], i);
	flip(a + 2, i);
	o[i] = uint(rd(a, i)) + uint(rd(b, i)) * 2u + uint(rc(c)) * 4u + uint(rc(&c[1])) * 8u;
}
