// EXPECT: valid
// C++17 [dcl.attr.deprecated]: allowed on a function template, and changes no call.
#include <metal_stdlib>
using namespace metal;
template <typename T> [[deprecated("x")]] T conv(T c) { return c * 2.0f; }
float conv(float3 c) { return c.x; }

kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{ out[i] = conv(1.0f); }
