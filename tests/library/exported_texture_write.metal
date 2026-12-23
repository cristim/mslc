// Exported helpers that write a texture keep the signature their importers declare: no Metal index is added
// (cristim/mslc#514), so their writes are not sRGB encoded.
#include <metal_stdlib>
using namespace metal;

void put(texture2d<float, access::write> t, uint2 p) {
	t.write(float4(0.5), p);
}

void forward(texture2d<float, access::write> t, uint2 p) {
	put(t, p);
}
