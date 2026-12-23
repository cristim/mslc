// EXPECT: error which has a copy constructor to run
// C++17 [dcl.struct.bind]: "auto [a] = q" initialises a hidden object from q, which runs the copy constructor;
// refused rather than copied without it.
#include <metal_stdlib>
using namespace metal;
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
kernel void structured_binding_copy_constructor_rejected(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	auto [a] = q;
	o[0] = a;
}
