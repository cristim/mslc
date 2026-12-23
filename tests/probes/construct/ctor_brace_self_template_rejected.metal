// EXPECT: error the braced list of the member "a"
// The same read in a class template.
template<typename T> struct S { T a[2]; S(T x) : a{x, a[0] + 1u} {} };
kernel void ctor_brace_self_template_rejected(device uint *o [[buffer(0)]]) {
	S<uint> s(3u);
	o[0] = 1u;
}
