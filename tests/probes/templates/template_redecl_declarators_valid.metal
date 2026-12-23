// EXPECT: valid
// DISASM: OpConstant %uint 1001
// DISASM: OpConstant %uint 2001
// DISASM: OpConstant %uint 3001
// DISASM: OpConstant %uint 4001
// DISASM: OpConstant %uint 5001
// Refs #579: the name of a parameter is left out of the comparison, also when it is spelled like a struct of the
// file, after a pointer's "*" and before "[". A type without a name ("const S", "unsigned int") stays.
// clang++ -std=c++17 stores 1006 2005 3003 4007 5008.
#include <metal_stdlib>
using namespace metal;
struct S { uint v; };
template <typename T> uint hidden(const S S);
template <typename T> uint hidden(const S s) { return s.v + uint(sizeof(T)) + 1001u; }
template <typename T> uint elaborated(const S, T);
template <typename T> uint elaborated(const S s, T t) { return s.v + uint(t) + 2001u; }
template <typename T> uint pointer(thread T *);
template <typename T> uint pointer(thread T *p) { return uint(p[1]) + 3001u; }
template <typename T, int N> uint sized(thread T a[N]);
template <class U, int M> uint sized(thread U b[M]) { return uint(b[0]) + M + 4001u; }
template <typename T> uint spelled(T a, unsigned int);
template <typename T> uint spelled(T a, unsigned int b) { return uint(a) + b + 5001u; }
kernel void template_redecl_declarators_valid(device uint *o [[buffer(0)]]) {
	S s = {1u};
	uint a[3] = {3u, 2u, 1u};
	o[0] = hidden<uint>(s);
	o[1] = elaborated(s, 3u);
	o[2] = pointer(a);
	o[3] = sized<uint, 3>(a);
	o[4] = spelled(3u, 4u);
}
