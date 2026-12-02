// EXPECT: valid
#include <metal_stdlib>
using namespace metal;
constant constexpr int kMode = 3;
kernel void k(device int* o [[buffer(0)]])
{
	if constexpr (sizeof(int) == 4) { o[0] = 1; } else { o[0] = 2; }
	constexpr int c = 3;
	if constexpr (c > 2) o[1] = 1;
	if constexpr (kMode == 3) o[2] = 3;
}
