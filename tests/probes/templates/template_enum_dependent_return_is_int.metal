// EXPECT: valid
// DISASM: %int_11
// DISASM-NOT: %int_99
// The return type conditional_t<..> is int for an enum T, whatever its parts name.
#include <metal_stdlib>
using namespace metal;
enum E : uint { a, b };
int g(int x) { return 11; }
int g(E x) { return 99; }
template <typename T> enable_if_t<true, conditional_t<!is_enum_v<T>, T, int>> pass(T x) { return int(x); }
kernel void k(device int* o [[buffer(0)]]) {
	E e = E(o[0]);
	o[0] = g(pass(e));
}
