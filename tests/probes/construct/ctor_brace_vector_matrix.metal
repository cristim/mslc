// EXPECT: valid
// DISASM: OpCompositeConstruct
// Vectors and matrices take braces as declarations do; clang++ with these types gives 2 and 3.
struct S { float2 f; float2x2 m; S(float x) : f{x, 2.0f}, m{float2(1.0f, 2.0f), float2(3.0f, x)} {} };
kernel void ctor_brace_vector_matrix(device uint *o [[buffer(0)]]) {
	S s(1.0f);
	o[0] = uint(s.f.y);
	o[1] = uint(s.m[1][0]);
}
