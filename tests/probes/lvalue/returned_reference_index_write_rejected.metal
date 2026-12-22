// EXPECT: error may write the object that a returned reference refers to
// Refs cristim/mslc#551: a built-in subscript reads the element after its index has written it: 7.
#include <metal_stdlib>
using namespace metal;

struct C {
	uint v;
	uint bump(uint x) { v += x; return v; }
	uint get(uint x) const { return v * 10u + x; }
	uint wm(thread C &b) const { b.v += 1u; return v; }
};
struct H { uint k[2]; C arr[2]; };
const thread H &sh(const thread H &h) { return h; }

kernel void k(device uint* out [[buffer(0)]]) {
	H h = { { 4u, 5u }, { { 2u }, { 3u } } };
	out[0] = sh(h).k[(h.k[0] = 7u, 0u)];
}
