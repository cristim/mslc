// EXPECT: error may write the object that a returned reference refers to
// FLAG: --compile-library
// Refs cristim/mslc#551: another library defines ext, which may write c before get reads it.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint get(uint x) const { return v * 10u + x; }
};
thread C &same(thread C &c) { return c; }
uint ext(thread C &c);

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	C c = { 1u };
	out[g] = same(c).get(ext(c));
}
