// A mutable reference bound to an element of an array of structs, to a field of a struct and to an element of an
// array field, in a call that chooses among overloads: the store lands in that element and nowhere else.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=3
struct S { float e[4]; };
struct T { int n; S s; S more[2]; float q[3]; };
inline void put(thread S& s, const device float* p, uint i) { s.e[i & 3] = p[i] + 1000.0f; }
inline void put(thread float& f, const device float* p, uint i) { f = p[i] + 3000.0f; }
inline void put(thread float& f, const device int* p, uint i) { f = float(p[i] & 255) + 4000.0f; }
inline void put(thread S& s, const device int* p, uint i) { s.e[i & 3] = float(p[i] & 255) + 2000.0f; }
kernel void k(const device float* a [[buffer(0)]], const device int* n [[buffer(1)]], device float* o [[buffer(2)]],
	uint i [[thread_position_in_grid]]) {
	S m[3] = {};
	T t = {};
	put(m[1], a, i);
	const uint which = i % 3;
	put(m[which], n + 1, i);
	put(t.s, a + 2, i + 1);
	T ts[2] = {};
	const uint side = i & 1;
	put(ts[1].more[side], a, i + 2);
	put(t.more[1], n, i);
	put(t.q[side], a + 1, i);
	put(ts[side].q[2], n, i + 1);
	for (uint j = 0; j < 4; ++j) {
		o[i * 16 + j] = m[0].e[j];
		o[i * 16 + 4 + j] = m[1].e[j];
		o[i * 16 + 8 + j] = m[2].e[j];
		o[i * 16 + 12 + j] = t.s.e[j] + float(t.n) + ts[1].more[0].e[j] + ts[1].more[1].e[j] + ts[0].more[1].e[j]
			+ t.more[1].e[j] + t.more[0].e[j] + t.q[j % 3] + ts[0].q[j % 3] + ts[1].q[j % 3];
	}
}
