// EXPECT: valid
// MSL specification 2.12.2: a helper of the struct's namespace, found by argument-dependent lookup and by name.
#include <metal_stdlib>
using namespace metal;
namespace N { struct S { device float* p; }; static float get(S s) { return s.p[0]; } }
kernel void k(N::S s, device float* o [[buffer(5)]]) { o[0] = get(s) + N::get(s); }
