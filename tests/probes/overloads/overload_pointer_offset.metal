// EXPECT: valid
// DISASM: 1111
// DISASM-NOT: 2222
// DISASM-NOT: 3333
// a + n, a - n, n + a and &a[i] point into the buffer a names, so they choose the overload its own pointer
// does: the device float* one here. Only the chosen overload is emitted, which is what the constants show.
#include <metal_stdlib>
using namespace metal;
inline float g(device float* p) { return p[0] + 1111.0f; }
inline float g(device half* p) { return float(p[0]) + 2222.0f; }
inline float g(const device float* p) { return p[0] + 3333.0f; }
inline float w(device float* p) { return g(p + 1) + g(&p[2]); }
kernel void k(device float* a [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	a[i] = g(a + 1) + g(a - 0) + g(2 + a) + g(&a[3]) + w(a);
}
