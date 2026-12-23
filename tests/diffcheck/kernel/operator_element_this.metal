// RUN: grid=16 local=8 cases=3 elems=128
// "this" of an operator[] inlined on an element, passed to reference parameters and non-const member functions, is
// copied in and out (cristim/mslc#581).
#include <metal_stdlib>
using namespace metal;

struct Z {
	uint x;
	uint y;
	static uint n(thread Z &a) { a.y += 1u; return a.y; }
	static uint one(thread uint &a) { a += 1u; return a; }
	uint bump() { y += 1u; return y; }
	thread uint &operator[](uint i) thread {
		if (i == 0u) { x = n(*this); }
		if (i == 1u) { thread Z &r = *this; x = n(r); x += one(this->y); uint t = one(x); x += t; }
		if (i == 2u) { x += bump(); }
		return y;
	}
};
struct H { uint pad; Z z[2]; };

kernel void k(device uint *r [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	H h = { 0u, { { 1u, 5u }, { g, g + 7u } } };
	h.z[1][g % 3u] += 40u;
	r[g * 8] = h.z[1].x;
	r[g * 8 + 1] = h.z[1].y;
	Z a[2] = { { g, 2u }, { 3u, 4u } };
	a[g % 2u][0] = a[g % 2u][2] + 1u;
	r[g * 8 + 2] = a[0].x * 1000u + a[0].y;
	r[g * 8 + 3] = a[1].x * 1000u + a[1].y;
}
