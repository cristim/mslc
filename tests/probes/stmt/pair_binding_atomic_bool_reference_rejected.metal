// EXPECT: error the atomic member "b" cannot be used as an ordinary value or place
// A reference binding of an atomic_bool member (#537, #544); Apple takes it, mslc does not yet.
#include <metal_stdlib>
using namespace metal;
struct S { uint a; atomic_bool b; };
kernel void k(device S* s [[buffer(0)]]) {
	device auto& [a, b] = s[0];
	atomic_store_explicit(&b, true, memory_order_relaxed);
	a = 7u;
}
