// EXPECT: error no matching function for call to "u"
// A call resolved through argument-dependent lookup above the redeclaration that adds a default does not see it.
#include <metal_stdlib>
using namespace metal;
namespace N {
struct S { float v; };
float u(S a, float b);
}
float caller(N::S a) { return u(a); }
namespace N {
float u(S a, float b = 2.0f) { return a.v + b; }
}
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = caller(N::S{float(g)}); }
