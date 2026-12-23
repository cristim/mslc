// EXPECT: valid
// DISASM: OpCompositeConstruct
// A C array and array<T, N> take their elements, the rest zero; clang++ gives 3 0 9.
struct S { uint c[3]; array<uint, 2> d; S(uint x) : c{x, x}, d{x, 9u} {} };
kernel void ctor_brace_array_member(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.c[1];
	o[1] = s.c[2];
	o[2] = s.d[1];
}
