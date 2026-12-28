// EXPECT: error the reference "r" is not the type of the place it is bound to: one is a packed vector
#include <metal_stdlib>
using namespace metal;
kernel void k(device char* o [[buffer(0)]]) {
	device float3& r = *(device packed_float3*)(o + 4);
	r = 1.0f;
}
