// EXPECT: error is followed by a parameter list
// The most vexing parse: "P p(P(x));" declares a function in C++, with a class template named without arguments.
template <typename T> struct P { T a; P(T x) : a(x) {} };
kernel void ctad_parameter_list_rejected(device uint *out [[buffer(0)]]) {
	uint x = 3u; P p(P(x)); out[0] = p.a;
}
