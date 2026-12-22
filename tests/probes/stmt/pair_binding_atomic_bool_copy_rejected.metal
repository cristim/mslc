// EXPECT: error cannot be copied
// A copy binding would copy the atomic_bool (#537, #544).
#include <metal_stdlib>
using namespace metal;
struct S { uint a; atomic_bool b; };
kernel void k(device S* s [[buffer(0)]], device uint* o [[buffer(1)]]) {
	auto [a, b] = s[0];
	o[0] = a;
}
