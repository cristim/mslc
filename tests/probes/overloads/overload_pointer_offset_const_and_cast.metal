// EXPECT: valid
// DISASM: 2222
// DISASM: 3333
// DISASM-NOT: 1111
// An offset into a const buffer reaches only the pointer to const, and an offset from a pointer cast has
// the type the cast names: the half overload for (device half*)a + 1.
#include <metal_stdlib>
using namespace metal;
inline float g(device float* p) { return p[0] + 1111.0f; }
inline float g(device half* p) { return float(p[0]) + 2222.0f; }
inline float g(const device float* p) { return p[0] + 3333.0f; }
kernel void k(device float* a [[buffer(0)]], const device float* c [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	a[i] = g(c + 1) + g(&c[2]) + g((device half*)a + 1);
}
