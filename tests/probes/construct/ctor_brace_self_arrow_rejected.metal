// EXPECT: error the braced list of the member "a"
// The same read through this->.
struct S { uint a[2]; S(uint x) : a{x, this->a[0] + 1u} {} };
kernel void ctor_brace_self_arrow_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = 1u;
}
