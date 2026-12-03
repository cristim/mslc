// EXPECT: valid
// DISASM: %float_0_25
// Refs #460: the default of a function template's parameter is read with the arguments bound, so T(3) is int(3) in
// the int instance; a type parameter no argument gives comes from its template default, and an explicit
// specialization takes the primary's default.
#include <metal_stdlib>
using namespace metal;
template <typename T> T lp(T a, T b, float t = 0.25) { return a + (b - a) * t; }
template <typename T = float> T mk(T x = T(3)) { return x; }
template <typename T> T sp(T x, T y = T(2)) { return x + y; }
template <> float sp<float>(float x, float y) { return x * y; }
template <typename T> struct W { T m(T a, T b = T(2)) const { return a + b; } };
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ W<int> w; out[i] = lp(1.0f, 3.0f) + mk() + float(mk<int>()) + sp(2.0f) + float(sp(2)) + float(w.m(1)); }
