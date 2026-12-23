// EXPECT: error the braced list of the member "a"
// A member function may read the member being initialised.
struct S { uint a[2]; uint first() const { return a[0]; } S(uint x) : a{x, first() + 1u} {} };
kernel void ctor_brace_self_function_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = 1u;
}
