// EXPECT: error cannot be converted to the parameter type metal::simdgroup_float8x8
// Only a matrix multiplies a matrix. Apple: invalid operands to binary expression.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 x(2.0f);
	auto d = x * 2.0f;
}
