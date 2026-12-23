// EXPECT: error the braced list of the member "a"
// [dcl.init.aggr]/6: C++ gives a[1] the stored a[0] plus 1.
struct S { uint a[2]; S(uint x) : a{x, a[0] + 1u} {} };
kernel void ctor_brace_self_element_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = 1u;
}
