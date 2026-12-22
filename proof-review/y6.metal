// EXPECT valid : two references to one buffer index in a vertex and a fragment function with stage_in; packed Aligned 4, unpacked Aligned 16
#include <metal_stdlib>
using namespace metal;
struct A { float3 p [[attribute(0)]]; };
struct V { float4 p [[position]]; float3 c; };
struct Args { constant packed_float3* v; device packed_float3* w; };
vertex V y6v(A a [[stage_in]], constant packed_float3& off [[buffer(1)]], constant float3& scale [[buffer(2)]], constant Args& args [[buffer(3)]])
{
	V v; v.p = float4(a.p * scale + off + *args.v, 1); v.c = off; return v;
}
fragment float4 y6f(V v [[stage_in]], constant packed_float3& off [[buffer(1)]], constant float3& scale [[buffer(2)]], device packed_float4& w [[buffer(3)]])
{
	w.xw = v.p.xy;
	return float4(v.c * scale + off, w[1]);
}
