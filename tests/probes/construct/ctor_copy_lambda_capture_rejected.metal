// EXPECT: error which has a copy constructor to run
// C++17 [expr.prim.lambda.capture]/15: a capture by copy initialises its member from the variable, which runs the
// copy constructor; refused rather than copied without it.
#include <metal_stdlib>
using namespace metal;
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
kernel void ctor_copy_lambda_capture_rejected(device uint *o [[buffer(0)]]) {
	Q q;
	q.a = 1u;
	auto f = [q]() { return q.a; };
	o[0] = f();
}
