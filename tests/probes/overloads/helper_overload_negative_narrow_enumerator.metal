// EXPECT: valid
// DISASM: %int_11
// DISASM: %int_12
// DISASM: %int_13
// DISASM-NOT: %int_99
// A negative enumerator of a short enum has the enum's type: it promotes to short before int (11), is two
// bytes, and deduces the same T as a variable of the enum (12), also through a const thread reference (13).
#include <metal_stdlib>
using namespace metal;
enum S : short { n = -5, p = 5 };
int g(short x) { return 11; }
int g(int x) { return 99; }
template <typename T> int two(T a, T b) { return 12; }
int w(S s) { return 13; }
int w(short s) { return 99; }
template <typename T> int through(const thread T& x) { T y = x; return w(y); }
kernel void k(device int* o [[buffer(0)]]) {
	S e = p;
	o[0] = g(n) + g(p);
	o[1] = two(n, e) + two(p, n);
	o[2] = through(n) + int(sizeof(n));
}
