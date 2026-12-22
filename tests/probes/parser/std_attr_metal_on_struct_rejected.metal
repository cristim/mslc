// EXPECT: error the attribute "buffer" cannot be written here
// A Metal attribute means nothing on a struct.
#include <metal_stdlib>
using namespace metal;

struct [[buffer(0)]] A { uint a; };
kernel void k(device uint *o [[buffer(0)]]) {
	o[0] = 1;
}
