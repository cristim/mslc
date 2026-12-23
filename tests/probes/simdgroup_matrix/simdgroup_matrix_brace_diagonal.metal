// EXPECT: valid
// DISASM: OpFunctionCall
// Apple accepts m{v} as the diagonal constructor.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m{1.0f};
}
