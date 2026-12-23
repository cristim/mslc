// EXPECT: valid
// DISASM: OpConstant %float 7
//
// Apple takes &x for a thread float* parameter, and it chooses the float overload.
#include <metal_stdlib>
using namespace metal;
float g(thread float *p) { return p[0] + 7.0f; }
float g(thread int *p) { return 0.0f; }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	float a = 1.0f;
	out[i] = g(&a);
}
