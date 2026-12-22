// EXPECT valid; the index of an array member of a braced struct value in a computed constant should be clamped (index_element.cpp emitElementAccess passes no length).
#include <metal_stdlib>
using namespace metal;
constant int n [[function_constant(0)]];
struct S { float a[3]; };
constant float x = S{ { 1.0f, 2.0f, 3.0f } }.a[n];
kernel void k(device float* out [[buffer(0)]]) { out[0] = n < 3 ? x : 0.0f; }
