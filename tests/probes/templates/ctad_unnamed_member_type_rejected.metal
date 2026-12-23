// EXPECT: error has another form
// The unnamed parameter is of a member typedef of T, so it does deduce T; mslc must not take it for a non-deduced one.
template <typename T = float> struct P { typedef T V; T a; P(V) : a(T(1)) {} };
kernel void ctad_unnamed_member_type_rejected(device uint *out [[buffer(0)]]) {
	P p(1u); out[0] = uint(p.a);
}
