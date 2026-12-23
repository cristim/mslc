// EXPECT: valid
// Refs #555. A template instantiated from a member body reaches a static function declared below that member.
// DISASM: OpConstant %uint 183
#include <metal_stdlib>
using namespace metal;
template <typename D> struct B { static uint g(uint a) { return D::f(a); } };
struct S {
	static uint h(uint a) { return B<S>::g(a); }
	static uint f(uint a) { return a + 183u; }
};
kernel void m(device uint* o [[buffer(0)]]) { o[0] = S::h(o[1]); }
