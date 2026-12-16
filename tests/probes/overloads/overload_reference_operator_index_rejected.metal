// EXPECT: error no matching function for call to "put"
// m[1][2] goes past the array's own index into the element's operator[]. Apple binds the float it returns by
// reference; here the result of an operator[] is a computed value, which no mutable reference parameter takes.
#include <metal_stdlib>
using namespace metal;
struct V { float e[4]; thread float& operator[](int i) { return e[i]; } };
inline void put(thread float& f, device float* p) { f = p[0]; }
inline void put(thread float& f, device half* p) { f = float(p[0]); }
kernel void k(device float* a [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	V m[2];
	put(m[1][2], a);
	a[i] = m[1].e[2];
}
