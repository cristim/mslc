// EXPECT: error the braced list of the member "p"
// The same read in an array<T, N>.
struct S { array<uint, 2> p; S(uint x) : p{x, p[0] + 1u} {} };
kernel void ctor_brace_self_std_array_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = 1u;
}
