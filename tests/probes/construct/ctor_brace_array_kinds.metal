// EXPECT: valid
// DISASM: OpConstant %uint 41
// DISASM: OpConstant %uint 43
// Members that are arrays of bool, of vectors, of structs and of arrays; clang++ gives 1 0 6 42 0 44.
struct P { uint x; uint y; };
struct S { bool b[2]; float2 v[2]; P p[2]; uint m[2][2]; S(uint x) : b{x > 2u}, v{float2(1.0f, 2.0f), float2(x)}, p{{x, 41u}}, m{{x, 2u}, {43u}} {} };
kernel void ctor_brace_array_kinds(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.b[0];
	o[1] = s.b[1];
	o[2] = uint(s.v[1].x + s.v[1].y);
	o[3] = s.p[0].y + 1u;
	o[4] = s.p[1].y;
	o[5] = s.m[1][0] + 1u + s.m[1][1];
}
