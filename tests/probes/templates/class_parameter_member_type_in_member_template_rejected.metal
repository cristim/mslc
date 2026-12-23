// EXPECT: error names a type here only with "typename" before it
// Refs #565. T is the class template's parameter; clang++ refuses this where S<Q> is instantiated.
#include <metal_stdlib>
using namespace metal;
struct Q { typedef uint b; };
template <typename T> struct S {
	template <typename U> static enable_if_t<(sizeof(T::b) > 0), uint> g(uint a) { return 1u; }
};
kernel void k(device uint *o [[buffer(0)]]) { o[0] = S<Q>::g<int>(1u); }
