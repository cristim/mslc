// EXPECT: valid
// Refs cristim/mslc#550: a conditional with a prvalue arm, or with arms of different types, is a temporary, so there
// is nothing to load again and a call beside it that writes is taken. out[0..3] are 103, 404, 705 and 903.
#include <metal_stdlib>
using namespace metal;

float take(thread const float &a, float b) { return a * 100.0f + b; }
uint takeu(thread const uint &a, uint b) { return a * 100u + b; }
float bumpf(thread float &y) { y += 1.0f; return y; }

kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	float x = 2.0f;
	float y = 2.0f;
	const bool c = g > 100000u;
	out[0] = uint(take(c ? x : 1.0f, bumpf(y)));
	out[1] = uint(take(c ? x : x * 2.0f, bumpf(y)));
	out[2] = uint(take(c ? x : float(7u), bumpf(y)));
	int i = 1;
	uint u = 9u;
	out[3] = takeu(c ? i : u, uint(bumpf(y)) - 3u);
}
