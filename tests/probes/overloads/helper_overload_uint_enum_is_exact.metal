// EXPECT: valid
// DISASM: %int_11
// DISASM: %int_12
// DISASM-NOT: %int_99
// The same enumeration is exact by value and by const reference, beside its underlying type.
#include <metal_stdlib>
using namespace metal;
enum class E : uint { A = 1 };
int f(E e) { return 11; }
int f(uint x) { return 99; }
int g(const thread E& e) { return 12; }
int g(int x) { return 99; }
kernel void k(device int* out [[buffer(0)]]) {
	E e = E::A;
	out[0] = f(e) + g(e);
}
