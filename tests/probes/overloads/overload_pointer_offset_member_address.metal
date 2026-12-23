// EXPECT: valid
// &s[1].y is a float pointer, which chooses the float overload: the other returns a float2.
#include <metal_stdlib>
using namespace metal;
struct S { float x; float y; };
inline float g(device float* p) { return 1.0f; }
inline float2 g(device S* p) { return 2.0f; }
kernel void k(device S* s [[buffer(0)]], device float* a [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	a[i] = g(&s[1].y);
}
