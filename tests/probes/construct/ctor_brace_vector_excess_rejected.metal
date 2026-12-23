// EXPECT: error a vector initializer list has too many components
// C++17 [dcl.init.list]: a float2 takes two components.
struct S { float2 f; S(float x) : f{x, x, x} {} };
kernel void ctor_brace_vector_excess_rejected(device float *o [[buffer(0)]]) {
	S s(1.0f);
	o[0] = s.f.x;
}
