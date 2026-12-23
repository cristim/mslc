// EXPECT: error narrowing initializer list conversion
// C++17 [dcl.init.list]/7: an int does not list-initialise a uint.
struct S { uint a; S(int x) : a{x} {} };
kernel void ctor_brace_scalar_narrowing_rejected(device uint *o [[buffer(0)]]) {
	S s(3);
	o[0] = s.a;
}
