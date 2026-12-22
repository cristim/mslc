// EXPECT: error cannot tell the type of argument 1
// An enumerator deduces nothing, one of an unnamed enum too.
enum { kThree = 3 };
template <typename T> struct P { T a; P(T x) : a(x) {} };
kernel void ctad_unnamed_enum_rejected(device uint *out [[buffer(0)]]) {
	P p(kThree); out[0] = uint(p.a);
}
