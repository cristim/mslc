// EXPECT: error is an array of another length
#include <metal_stdlib>
using namespace metal;
struct Scaled { thread float* value; float scale; };
static float first(array<Scaled, 3> all) { return all[0].scale; }
fragment float4 f() {
	float value = 1;
	array<Scaled, 1> all;
	all[0].value = &value;
	all[0].scale = 1;
	return first(all);
}
