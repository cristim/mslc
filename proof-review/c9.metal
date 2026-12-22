// EXPECT valid. Names: namespace constants, a parameter, a file-scope array and a struct member that hide; default argument; template instance. out[0] = t + 5 with t = s*2+4.
#include <metal_stdlib>
using namespace metal;
constant float s [[function_constant(0)]];
constant float tab[2] = { 1.0f, 4.0f };
namespace N { constant float t = s * 2.0f + tab[1]; }
struct S { float s; float tab; };
template <typename T> T add(T x, T y = T(N::t)) { return x + y; }
static float h(float s, S tab) { return N::t + s * 0 + tab.s * 0; }
kernel void k(device float* out [[buffer(0)]]) { S o = { 1, 2 }; out[0] = add(5.0f); out[1] = h(3.0f, o); }
