// EXPECT: error which has a constructor, needs a value for every element
// Apple: the constructors are thread-qualified, so a threadgroup matrix has no default constructor.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	threadgroup simdgroup_float8x8 m[2];
}
