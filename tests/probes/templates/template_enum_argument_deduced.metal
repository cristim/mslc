// EXPECT: valid
// DISASM: %int_11
// DISASM: %int_22
// DISASM-NOT: %int_99
// [temp.deduct.call]: T is the enumeration, not its underlying type, so f(e) and f(uint(e)) are two
// instances (11 and 22), and f(T) inside the first calls the overload of E, never that of uint (99).
#include <metal_stdlib>
using namespace metal;
enum class E : uint { A = 1 };
int g(E e) { return 11; }
int g(uint x) { return 99; }
template <typename T> int f(T x) { return is_enum_v<T> ? g(E(x)) : 22; }
template <typename T> int h(T x) { return g(x); }
kernel void k(device int* out [[buffer(0)]]) {
	E e = E(out[0]);
	out[0] = f(e);
	out[1] = f(uint(e));
	out[2] = h(e);
}
