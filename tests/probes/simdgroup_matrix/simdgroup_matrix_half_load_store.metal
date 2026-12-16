// EXPECT: valid
// DISASM: OpCapability Float16
// DISASM-MATCH: OpTypeArray %half %uint_64
// simdgroup_half8x8 holds 64 half elements.
#include <metal_stdlib>
using namespace metal;
kernel void k(device half* h [[buffer(0)]], device half* o [[buffer(1)]]) {
	simdgroup_half8x8 m;
	simdgroup_load(m, h);
	simdgroup_store(m, o + 64);
}
