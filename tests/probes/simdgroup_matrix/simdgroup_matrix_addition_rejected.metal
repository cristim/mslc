// EXPECT: error no operator+ for a struct operand
// Only the product is defined. Apple: invalid operands to binary expression.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m(2.0f);
	auto d = m + m;
}
