// EXPECT valid : every vector load and store through c, d, r and q is Aligned 4, none 8 or 16 (typedef, alias, helper template, conditional, increments)
#include <metal_stdlib>
using namespace metal;
typedef packed_float3 pf3;
using pi4 = packed_int4;
template<typename T> static float sum(T v) { return float(v[0]) + float(v[1]); }
static float cref(constant pf3& v, uint i) { return v[i] + v.z; }
static float tref(thread const packed_float3& v) { return v.x; }
static void out(thread float& r) { r += 1.0f; }
kernel void y1(constant pf3& c [[buffer(0)]], device packed_float3& d [[buffer(1)]], device pi4& q [[buffer(2)]],
	constant packed_float2& w [[buffer(3)]], device float* o [[buffer(4)]], uint i [[thread_position_in_grid]])
{
	d.yx = d.xy;
	d.zx += w;
	d = -d;
	d *= float3(c);
	d[i % 3u] = c[2 - i % 3u];
	q += 1;
	q.wz = q.xy;
	q[i & 3u] -= 2;
	const device packed_float3& r = d;
	constant pf3& s = c;
	float t = d.x;
	out(t);
	d.x = t;
	float3 m = i > 2u ? float3(c) : float3(d);
	packed_float3 copy = d;
	o[i] = sum(c) + sum(float3(d)) + cref(c, i % 3u) + tref(copy) + r.y + s.x + dot(float3(r), float3(s)) + m.x + sum(w) + float(q.x) + length(float3(c.zyx));
}
