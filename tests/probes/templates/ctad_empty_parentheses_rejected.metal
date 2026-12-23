// EXPECT: error declares a function in C++
// A function declaration in C++, which may not return a class template without its arguments.
template <typename T = uint> struct P { T a; P() : a(T(4)) {} };
kernel void ctad_empty_parentheses_rejected(device uint *out [[buffer(0)]]) {
	P p(); out[0] = p.a;
}
