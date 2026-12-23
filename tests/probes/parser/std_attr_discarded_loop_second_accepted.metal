// EXPECT: valid
// The discarded branch of an if constexpr ends where it ends with attributes on it: the store after it stays.
// DISASM: OpConstant %int 22
// DISASM: OpConstant %int 55
// DISASM-NOT: OpConstant %int 11
#include <metal_stdlib>
using namespace metal;

template <int N> void f(device uint *o) {
	if constexpr (N == 1) [[unroll]] for (uint i = 0; i < 2; ++i) {
		o[i] = 11;
	} else [[unroll(2)]] for (uint i = 0; i < 2; ++i) {
		o[i] = 22;
	}
	o[4] = 55;
}
kernel void k(device uint *o [[buffer(0)]]) { f<2>(o); }
