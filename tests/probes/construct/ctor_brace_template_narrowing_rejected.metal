// EXPECT: error narrowing initializer list conversion
// The instance with T = int narrows into a uint.
struct U { uint a; template <typename T> U(T x) : a{x} {} };
kernel void ctor_brace_template_narrowing_rejected(device uint *o [[buffer(0)]]) {
	int i = int(o[1]);
	U u(i);
	o[0] = u.a;
}
