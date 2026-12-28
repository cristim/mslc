// EXPECT: error coherent
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]]) {
	coherent device auto* p = o + 1;
	device uint* q = p;
	q[0] = 1;
}
