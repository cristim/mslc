// EXPECT: valid
// MSL 6.16: a pointer local given to a helper, and a pointer to a single variable forwarded to a
// nested helper. The rewrite of pointer uses leaves these arguments for the callee.
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
float first(thread float* p) { return p[0]; }
void add(thread float* p, float v) { *p += v; }
void nested(thread float* p) { add(p, 1.0f); add(p, 2.0f); }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	float a[4] = { 1, 2, 3, 4 };
	thread float* p = a + 1;
	o[0] = first(p) + first(p) * 2.0f;
	float x = 1;
	nested(&x);
	o[1] = x;
}
