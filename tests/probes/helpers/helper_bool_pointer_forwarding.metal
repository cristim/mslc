// EXPECT: valid
// DISASM-MATCH: OpFunctionParameter %_ptr_PhysicalStorageBuffer_uchar
// DISASM-MATCH: OpFunctionParameter %_ptr_PhysicalStorageBuffer_uint
// DISASM-MATCH: OpFunctionParameter %_ptr_PhysicalStorageBuffer__arr_uchar_uint_2
// DISASM-NO-MATCH: OpTypePointer PhysicalStorageBuffer %(v[234])?bool
//
// MSL 4.1 section 4: a bool pointer passed on through nested helpers, a template,
// a member function and a conditional, and chosen among overloads by its written
// type (#522).
#include <metal_stdlib>
using namespace metal;

static uint pick(const device bool* p) { return p[0] ? 1u : 0u; }
static uint pick(const device uint* p) { return p[0] + 10u; }
static uint pick(const device uchar* p) { return uint(p[0]) + 20u; }
static bool inner(const device bool* p, uint i) { return p[i]; }
static bool outer(const device bool* p, uint i)
{
	return inner(p, i) != inner(p + 1, i) || inner(&p[2], i);
}
template<typename T> static T at(const device T* p, uint i) { return p[i]; }
struct Reader {
	bool get(const device bool* p, uint i) const { return p[i]; }
};

kernel void helper_bool_pointer_forwarding(const device bool* a [[buffer(0)]],
                                           const device bool* b [[buffer(1)]],
                                           const device uint* u [[buffer(2)]],
                                           const device uchar* c [[buffer(3)]],
                                           const device bool2* v [[buffer(4)]],
                                           device uint* o [[buffer(5)]],
                                           uint i [[thread_position_in_grid]])
{
	Reader reader;
	bool2 pair = at(v, i);
	o[i] = pick(a) + pick(u) + pick(c) + uint(outer(a, i)) + uint(at(b, i)) + uint(pair.x)
		+ uint(reader.get(a, i)) + uint(inner(i > 3u ? a : b, i));
}
