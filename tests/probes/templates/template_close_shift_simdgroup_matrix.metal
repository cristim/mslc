// EXPECT: valid
// Refs #535. ">>" after the sizes of a simdgroup_matrix closes its list and the one around it.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { T held; };
template <typename O> int size() { return 4; }
kernel void k(device int* o [[buffer(0)]]) {
	Box<simdgroup_matrix<float, 8, 8>> a;
	o[0] = size<simdgroup_matrix<float, 8, 8>>() + size<Box<simdgroup_matrix<half, 8>>>();
}
