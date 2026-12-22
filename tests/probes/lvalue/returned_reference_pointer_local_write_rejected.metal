// EXPECT: error may write the object that a returned reference refers to
// Refs cristim/mslc#551: wm writes a[0], which p[0] names: 2.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	uint get(uint x) const { return v * 10u + x; }
	uint wm(thread C &b) const { b.v += 1u; return v; }
};
const thread C &same(const thread C &c) { return c; }

kernel void k(device uint* out [[buffer(0)]]) {
	C a[2] = { { 1u }, { 5u } };
	thread C *p = a;
	out[0] = same(p[0]).wm(a[0]);
}
