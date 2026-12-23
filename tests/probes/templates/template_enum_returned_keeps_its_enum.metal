// EXPECT: valid
// DISASM: %int_11
// DISASM-NOT: %int_99
// A template returning its T returns the enumeration T was deduced from, so the result is exact for
// f(E) (11) and initialises an E.
#include <metal_stdlib>
using namespace metal;
enum E { ea = 3, eb };
int f(E e) { return 11; }
int f(uint x) { return 99; }
template <typename T> T same(T x) { return x; }
kernel void k(device int* out [[buffer(0)]]) {
	E y = same(eb);
	out[0] = f(same(y));
}
