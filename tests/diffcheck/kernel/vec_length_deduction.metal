// RUN: grid=8 local=8 cases=3
// The length N of vec<T, N> in function templates (#499): deduced from a vector beside a default (the
// deduced length wins, the default fills an N nothing deduces, a later default reads a deduced one), and a
// length that computes with N (vec<T, N + 1>) in a return type, a local, a parameter and a pointer, which
// deduces nothing and takes N from another parameter; where it would make a vec of 5 the function beside the
// template is called, also where the template takes a pointer to that vec or a reference to an array of it.
// Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { T value; };
template <typename T, int N = 2> static T last(vec<T, N> v) { return v[N - 1] * T(N); }
template <int N = 2> static float lastf(vec<float, N> v) { return v[N - 1] - float(N); }
template <typename T, int N = 3> static vec<T, N> splat(T x) { return vec<T, N>(x); }
template <typename T, int N, int M = N + 1> static vec<T, M> grow(vec<T, N> v) { return vec<T, M>(v, T(M)); }
template <typename T, bool B = is_same<T, float>::value> static int isFloat(T x) { return B ? 1 : 2; }
template <typename T, int N> static vec<T, N + 1> ext(vec<T, N> v) { vec<T, N + 1> r = vec<T, N + 1>(v, T(9)); return r; }
static float4 ext(float4 v) { return v * 2.0f; }
template <typename T, int N> static vec<T, N + 1> extr(vec<T, N> v) { return vec<T, N + 1>(v, T(7)); }
static float4 extr(const thread float4& v) { return v * 3.0f; }
template <typename T, int N> static vec<T, N - 1> cut(vec<T, N> v) { return vec<T, N - 1>(v.y, v.x); }
template <typename T, int N, int M> static vec<T, N + M> cat(vec<T, N> a, vec<T, M> b) { return vec<T, N + M>(a, b); }
template <typename T, int N> static T pairSum(vec<T, N> v, vec<T, N + 1> w) { return v[N - 1] + w[N] * T(N); }
template <typename T, int N> static T boxed(vec<T, N> v, Box<vec<T, N + 1>> b) { return v[0] - b.value[N]; }
template <typename T, int N> static T pointed(vec<T, N> v, thread vec<T, N + 1>* p) { return v[N - 1] * p[1][N]; }
template <typename T, int N> static int ptrd(vec<T, N> v, thread vec<T, N + 1>* p) { return N; }
static float4 ptrd(float4 v, thread float4* p) { return v + p[1]; }
template <typename T, int N> static T cref(vec<T, N> v, constant vec<T, N + 1>& w) { return v[N - 1] + w[N]; }
template <typename T, int N> static int aref(vec<T, N> v, thread vec<T, N + 1> (&q)[2]) { return 1; }
static float3 aref(float2 v, thread float3* p) { return p[1] * v.y; }
template <typename T, int N> static int pick(vec<T, N> v, vec<T, N + 1> w) { return 1; }
static int pick(float2 v, float3 w) { return 2; }
struct S {
	float scale;
	template <typename T, int N = 2> T lastScaled(vec<T, N> v) const { return v[N - 1] * T(scale); }
};
kernel void k(const device float4* in [[buffer(0)]], const device int4* ini [[buffer(1)]],
	device float* o [[buffer(2)]], device int* oi [[buffer(3)]], constant float4* cin [[buffer(4)]],
	uint g [[thread_position_in_grid]]) {
	float4 a = in[g];
	int4 b = ini[g];
	S s;
	s.scale = 3.0f;
	Box<float3> box;
	box.value = a.yzw;
	float3 arr[2] = { a.xyz, a.wzy };
	o[g * 8 + 0] = last(a) + last(a.xyz) + last(a.xy) + last<float, 4>(a);
	o[g * 8 + 1] = lastf(a) + lastf(a.zw) + splat(a.x).z + splat<float, 2>(a.y).y;
	o[g * 8 + 2] = grow(a.xyz).w + grow(a.xy).z + grow(a.xy).y;
	float4 e3 = ext(a.xyz);
	float3 e2 = ext(a.xy);
	float3 e2b = ext(a.zw);
	float4 e4 = ext(a);
	float4 r4 = extr(a);
	float4 r4b = extr(a + 1.0f);
	float3 r2 = extr(a.xy);
	o[g * 8 + 3] = e3.w + e2.y + e2b.z + e4.w + r4.z + r4b.y + r2.z + cut(a.yzw).y + cut(a.xyz).x;
	float4 c = cat(a.xy, a.wz);
	o[g * 8 + 4] = c.x + 2.0f * c.y + 3.0f * c.z + 4.0f * c.w;
	o[g * 8 + 5] = pairSum(a.xy, a.yzw) + pairSum(a.xyz, a);
	float4 arr4[2] = { a, a.wzyx };
	float4 pd = ptrd(a, arr4);
	float3 ar = aref(a.xy, arr);
	o[g * 8 + 6] = boxed(a.zw, box) + pointed(a.xy, arr) + pd.y + float(ptrd(a.xy, arr)) + ar.z + cref(a.xyz, cin[g]);
	o[g * 8 + 7] = s.lastScaled(a) + s.lastScaled(a.xy);
	int4 ei = ext(b.xyz);
	oi[g * 8 + 0] = last(b) + last(b.xy) + grow(b.xy).z + ei.w + cut(b.wzy).x;
	oi[g * 8 + 1] = isFloat(a.x) * 10 + isFloat(b.x);
	oi[g * 8 + 2] = pick(a.xy, a.xyz) * 10 + pick(a.xyz, a) + pairSum(b.xy, b.yzw);
	oi[g * 8 + 3] = splat(b.x).z + cat(b.xy, b.zw).w + s.lastScaled(b.xyz);
}
