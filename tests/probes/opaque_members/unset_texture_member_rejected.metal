// EXPECT: error is not assigned
// Nothing can stand in for a texture that was never assigned.
#include <metal_stdlib>
using namespace metal;
struct Image { texture2d<float> pixels; float scale; };
static float4 look(Image image) { return image.pixels.read(uint2(0)) * image.scale; }
fragment float4 f() {
	Image image;
	image.scale = 2;
	return look(image);
}
