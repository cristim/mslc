// EXPECT: valid
// FLAG: --stage
// FLAG: kernel
// The fragment stage cannot be taken apart. Nothing of it reaches the kernel, which --stage selects.
#include <metal_stdlib>
using namespace metal;
struct Image { texture2d<float> pixels; };
struct Io { thread float4* color; Image image; float scale; };
static float4 look(Io io) { return io.image.pixels.read(uint2(0)) * *io.color; }
fragment float4 f() {
	float4 color[2] = {1, 2};
	Io io = {&color[1], 2.0f};
	return look(io);
}
kernel void k(device int* out [[buffer(0)]]) { out[0] = 1; }
