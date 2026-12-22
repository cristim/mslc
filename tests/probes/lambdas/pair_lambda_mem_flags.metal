// EXPECT: valid
// A lambda takes mem_flags and passes it to a barrier (#534, #538).
// DISASM-MATCH: OpControlBarrier
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]]) {
	auto wait = [](mem_flags flags) { threadgroup_barrier(flags); };
	wait(mem_flags::mem_threadgroup);
	o[0] = 1u;
}
