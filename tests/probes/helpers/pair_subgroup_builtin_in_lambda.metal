// EXPECT: valid
// A lambda that calls a helper reading a subgroup built-in lists it on the entry point (#536, #538).
// DISASM-ENTRY-BUILTINS: k GlobalInvocationId, SubgroupLocalInvocationId
#include <metal_stdlib>
using namespace metal;
uint next(uint x) { return quad_shuffle_up(x, 1); }
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
	auto f = [](uint x) { return next(x); };
	o[t] = f(o[t]);
}
