// EXPECT: valid
// DISASM: %int_11
// DISASM: %ulong_8
// DISASM-NOT: %int_99
// operator[] with an enumeration index picks the overload of that enumeration (11), also inside
// sizeof, where it returns an 8 byte long and the uint one a 1 byte char.
#include <metal_stdlib>
using namespace metal;
enum class E : uint { A, B };
struct S { int v; int operator[](E e) const { return 11; } int operator[](uint i) const { return 99; } };
struct W { int v; long operator[](E e) const { return 0; } char operator[](uint i) const { return 0; } };
kernel void k(device int* out [[buffer(0)]]) {
	S s;
	W w;
	s.v = out[0];
	w.v = out[0];
	E e = E::B;
	out[0] = s[e];
	out[1] = int(sizeof(w[E::B]));
}
