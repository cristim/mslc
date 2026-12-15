// EXPECT: valid
// DISASM-MATCH: OpSRem %int %[0-9]+ %int_9
// The diagonal constructor writes its value where the element index is a multiple of 9.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m(a[0]);
	simdgroup_store(m, o);
}
