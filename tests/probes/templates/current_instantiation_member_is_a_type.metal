// EXPECT: valid
// Refs #565. In a member template, S<T>::b of its own class S<T> is a type without typename.
// DISASM: OpConstant %uint 71
#include <metal_stdlib>
using namespace metal;
template <typename T> struct S {
	typedef uint2 b;
	template <typename U> static enable_if_t<(sizeof(S<T>::b) == 8), uint> f(uint v) { return 71u; }
};
kernel void k(device uint *o [[buffer(0)]]) { o[0] = S<int>::f<int>(1u); }
