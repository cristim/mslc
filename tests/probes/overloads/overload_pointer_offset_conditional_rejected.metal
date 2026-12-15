// EXPECT: error a pointer argument other than a local array
// (c ? w : r) + 1 has the common type of its arms, const here, which Apple ranks by. One arm does not give it,
// so the offset from a conditional is not ranked.
#include <metal_stdlib>
using namespace metal;
inline float g(device float* p) { return 1.0f; }
inline float g(const device float* p) { return 2.0f; }
kernel void k(device float* w [[buffer(0)]], const device float* r [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	w[i] = g((i > 3 ? w : r) + 1);
}
