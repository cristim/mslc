// EXPECT: error a pointer argument other than a local array
// &s[1].y points at a member, not at an element of what s points at, and is still not ranked.
#include <metal_stdlib>
using namespace metal;
struct S { float x; float y; };
inline float g(device float* p) { return 1.0f; }
inline float g(device S* p) { return 2.0f; }
kernel void k(device S* s [[buffer(0)]], device float* a [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	a[i] = g(&s[1].y);
}
