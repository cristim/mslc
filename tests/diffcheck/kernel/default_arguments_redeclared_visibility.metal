// RUN: grid=8 local=8 cases=3 elems=256
// Redeclared defaults do not affect earlier calls, non-dependent template ADL calls, or calls inside earlier
// defaults; unevaluated sizeof in defaults uses the declaring signature's parameters including itself.
#include <metal_stdlib>
using namespace metal;

constant int kTable[2] = { 4, 8 };
constant half shadowParam = 1.0h;

float f(int a) { return float(a) + 100.0f; }
float f(float a, float b) { return a + b; }

float call_before(float x) { return f(x); }
template <typename T>
float tmpl_before(T x) { return f(x); }
auto auto_before(float x) { return f(x); }
float default_caller(float x = f(1.5f)) { return x; }

float f(float a, float b = 2.0f);

float auto_default_caller(float x = auto_before(1.5f)) { return x; }

float call_after(float x) { return f(x); }

float u(float a, float b, float c = 1.0f);
float u_mid(float x) { return u(x, 4.0f); }
float u(float a, float b = 2.0f, float c);
float u(float a, float b, float c) { return a + b * 10.0f + c * 100.0f; }

template <typename T, int N = 0>
T bracket_shift(T v, int x = kTable[N < 1] >> 1) { return v + T(x); }

float sizeof_expr(int a, int x = sizeof(a + 1)) { return float(x); }
float sizeof_redecl_shadow(float4 shadowParam, int n = sizeof(shadowParam + shadowParam));
float sizeof_redecl_shadow(float4 renamed, int n) { return renamed.x * 0.0f + float(n); }
float sizeof_self_shadow(float4 shadowParam = float4(sizeof(shadowParam + shadowParam))) { return shadowParam.x; }

namespace N {
struct S { float v; };
float adl_fn(S a, float b);
template <typename U> float adl_fn(U a) { return a.v + 100.0f; }
}
template <typename T>
float caller_nondep(T x) { return adl_fn(N::S{1.5f}) + float(x) * 0.0f; }
namespace N {
float adl_fn(S a, float b = 2.0f) { return a.v + b; }
}

struct A { int x; };
struct B { int y; };
A ret_fn(int a) { return A{a + 100}; }
B ret_fn(float a, float b) { return B{int(a + b)}; }
int returning_before(float x) { return ret_fn(x).x; }
B ret_fn(float a, float b = 2.0f);

kernel void k(device float* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	float x = float(g) + 0.5f;
	o[g * 16 + 0] = call_before(x);
	o[g * 16 + 1] = tmpl_before(x);
	o[g * 16 + 2] = call_after(x);
	o[g * 16 + 3] = u_mid(x) + u(x) + bracket_shift(x) + sizeof_expr(int(g));
	o[g * 16 + 4] = sizeof_redecl_shadow(float4(x)) + sizeof_self_shadow();
	o[g * 16 + 5] = caller_nondep(x);
	o[g * 16 + 6] = default_caller();
	o[g * 16 + 7] = float(returning_before(x));
	o[g * 16 + 8] = auto_default_caller();
}
