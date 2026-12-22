// EXPECT: error may write what another operand of it reads
// Refs cristim/mslc#550: an object chosen by a conditional cannot be read after the argument here.
#include <metal_stdlib>
using namespace metal;
struct C {
	uint v;
	uint bump(uint x) thread { v += x; return v; }
	void add(uint x) thread { v += x; }
	uint get(uint x) const { return v * 10u + x; }
};
kernel void k(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ C a[2] = { { 1 }, { 5 } }; o[0] = (i > 0u ? a[0] : a[1]).get(a[0].bump(1)); }
