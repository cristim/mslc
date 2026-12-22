// EXPECT error: a float gate on a function template parameter (requireScalarGates walks functions, helpers and structs only).
#include <metal_stdlib>
using namespace metal;
constant float s [[function_constant(0)]];
constant float g = s * 2.0f;
constant bool2 bv [[function_constant(1)]];
template <typename T> T f(T x, T y [[function_constant(g)]], T z [[function_constant(bv)]]) { return x; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = f(1.0f, 2.0f, 3.0f); }
