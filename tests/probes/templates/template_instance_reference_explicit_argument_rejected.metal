// EXPECT: error is ambiguous
// Refs #580: the same with a class template instance beside a plain reference (clang++: ambiguous).
#include <metal_stdlib>
using namespace metal;
template <typename T> struct B { T v; };
template <typename R, typename T> uint f(thread B<T> &, R) { return 1u; }
template <typename R, typename T> uint f(thread T &, uint) { return 2u; }
kernel void template_instance_reference_explicit_argument_rejected(device uint *o [[buffer(0)]]) {
	B<uint> b = {1u};
	o[0] = f<uint>(b, 1u);
}
