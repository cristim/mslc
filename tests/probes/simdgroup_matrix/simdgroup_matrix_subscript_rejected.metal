// EXPECT: error has no operator[]
// Apple: the type does not provide a subscript operator. The elements are reached by load and store only.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	simdgroup_float8x8 m(2.0f);
	float d = m[0];
}
