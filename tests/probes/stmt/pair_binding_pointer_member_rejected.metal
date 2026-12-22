// EXPECT: error whose member "p" is a pointer, a texture or a sampler
// A binding of a struct with a pointer member (#537, #546); Apple takes it, mslc does not yet.
#include <metal_stdlib>
using namespace metal;
struct R { device float* p; uint n; };
kernel void k(constant R& r [[buffer(0)]], device float* o [[buffer(1)]]) {
	constant auto& [p, n] = r;
	o[n] = p != nullptr ? p[0] : 5.0f;
}
