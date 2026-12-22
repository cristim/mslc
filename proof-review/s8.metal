// EXPECT: valid: the helper is found through argument-dependent lookup
#include <metal_stdlib>
using namespace metal;
namespace N { struct S { device float* p; }; static float get(S s) { return s.p[0]; } }
kernel void k(N::S s, device float* o [[buffer(5)]]) { o[0] = get(s) + N::get(s); }
