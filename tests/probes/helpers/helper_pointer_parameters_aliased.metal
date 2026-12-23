// EXPECT: valid
// SPIR-V 2.18.2: one Function variable can reach both thread pointer parameters, so they are
// decorated Aliased.
// DISASM-MATCH: OpDecorate %[A-Za-z0-9_]+ Aliased
#include <metal_stdlib>
using namespace metal;
void add(thread float* a, thread float* b) { *a += 1.0f; *b += *a; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	float x = 1;
	add(&x, &x);
	o[0] = x;
}
