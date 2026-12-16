// EXPECT: error "<template K>" is not an integer constant
// Refs #499: the length of the referenced array cannot be deduced; the template is refused where it is
// read, never dropped (Apple: accepted).
#include <metal_stdlib>
using namespace metal;
template <typename T, int K>
static T f(const thread T (&a)[K]) {
	return a[K - 1];
}

kernel void k(device float* out [[buffer(0)]]) {
	float a[2] = { 1.0f, 2.0f };
	out[0] = f(a);
}
