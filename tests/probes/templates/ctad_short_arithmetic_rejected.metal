// EXPECT: error write the argument list, as in P<float>
// C++ promotes a ushort to an int here; mslc deduces from an operator only where nothing converts.
template <typename T> struct P { T a; P(T x) : a(x) {} };
kernel void ctad_short_arithmetic_rejected(device uint *out [[buffer(0)]]) {
	ushort s = 65535; P p(s + s); out[0] = uint(p.a);
}
