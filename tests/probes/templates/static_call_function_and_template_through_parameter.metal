// EXPECT: valid
// Refs #555 (values from clang++ -std=c++17). A member of a class template calls a static function and a static member
// template of the same name through T, for a struct declared below it.
// DISASM: OpConstant %uint 181
// DISASM: OpConstant %uint 182
#include <metal_stdlib>
using namespace metal;
template <typename T> struct C { static uint g(uint a) { return T::f(a) * 10u + T::f(a, 1.0f); } };
struct S {
	static uint f(uint a) { return 181u; }
	template <typename U> static uint f(uint a, U b) { return 182u; }
};
kernel void m(device uint* o [[buffer(0)]]) { o[0] = C<S>::g(o[1]); }
