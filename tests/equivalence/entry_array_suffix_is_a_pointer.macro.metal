// An array suffix on a parameter of an entry point or a helper is a pointer (C++17 [dcl.fct]/5): the same module
// as the .expanded file, which spells the stars.
#include <metal_stdlib>
using namespace metal;
struct S { float a; float4 b; };
float second(constant float4 v[]) { return v[1].y; }
kernel void k(constant float4 v[] [[buffer(1)]], device const S s[] [[buffer(2)]],
	device packed_float3 p[] [[buffer(3)]], device atomic_uint a[] [[buffer(4)]],
	threadgroup float t[] [[threadgroup(0)]], device float o[] [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	t[0] = v[i].x;
	atomic_fetch_add_explicit(a, 1u, memory_order_relaxed);
	atomic_fetch_add_explicit(&a[1], 2u, memory_order_relaxed);
	float3 q = p[i];
	p[i + 1] = q;
	o[i] = v[1].x + (*v).y + (v + 1)->z + s->a + (s + i)->b.w + q.x + second(v) + second(v + i) + t[0]
		+ float(sizeof(v) + sizeof(v[0]) + sizeof(*s) + sizeof(p[0]));
}
template <typename T> kernel void tk(constant T v[] [[buffer(0)]], device T o[] [[buffer(1)]]) { o[0] = v[1]; }
template [[host_name("tk_int")]] kernel void tk<int>(constant int v[], device int o[]);
vertex float4 vs(constant float4 v[] [[buffer(1)]], uint i [[vertex_id]]) { return v[i]; }
fragment float4 fs(constant float v[] [[buffer(2)]]) { return float4(v[0], v[1], *(v + 2), 1.0f); }
