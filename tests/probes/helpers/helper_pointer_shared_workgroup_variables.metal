// EXPECT: valid
// MSL 4.4: one helper, two kernels, threadgroup arguments, variables and offsets; each entry
// point lists its own Workgroup variables, and thread pointers into one array may alias.
// DISASM-MATCH: OpEntryPoint GLCompute %[A-Za-z0-9_]+ "k1"
// DISASM-MATCH: OpEntryPoint GLCompute %[A-Za-z0-9_]+ "k2"
#include <metal_stdlib>
using namespace metal;
void put(threadgroup float* q, float v) { q[0] = v; }
void fwd(threadgroup float* q, float v) { put(q, v); put(q + 1, v); }
void swp(thread float* a, thread float* b) { float t = *a; *a = *b; *b = t; }
kernel void k1(device float* o [[buffer(0)]], threadgroup float* t [[threadgroup(0)]], uint i [[thread_position_in_grid]])
{
	threadgroup float u[4]; threadgroup float v[8];
	fwd(t, 1); fwd(u, 2); fwd(&v[i & 3u], 3);
	o[0] = t[1] + u[1] + v[1];
}
kernel void k2(device float* o [[buffer(0)]], threadgroup float* t [[threadgroup(0)]], uint i [[thread_position_in_grid]])
{
	threadgroup float u[4];
	fwd(t + 2, 1); fwd(u, 2);
	float a[3] = { 1, 2, 3 };
	for (uint j = 0; j < 2; ++j) { swp(&a[j], &a[j + 1]); }
	o[0] = t[3] + u[1] + a[2];
}
