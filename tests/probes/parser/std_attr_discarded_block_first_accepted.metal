// EXPECT: valid
// The discarded branch of an if constexpr ends where it ends with attributes on it: the store after it stays.
// DISASM: OpConstant %int 11
// DISASM: OpConstant %int 55
// DISASM-NOT: OpConstant %int 22
#include <metal_stdlib>
using namespace metal;

template <int N> void f(device uint *o) {
	if constexpr (N == 1) [[likely]] {
		o[0] = 11;
	} else [[unlikely]] {
		o[1] = 22;
	}
	o[4] = 55;
}
kernel void k(device uint *o [[buffer(0)]]) { f<1>(o); }
