// EXPECT: error passes 1 arguments, and it takes 2
// A call resolved through a using declaration above the redeclaration that adds a default does not see that default.
#include <metal_stdlib>
using namespace metal;
namespace N {
float u(float a, float b);
}
using N::u;
float caller(float a) { return u(a); }
namespace N {
float u(float a, float b = 2.0f) { return a + b; }
}
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = caller(float(g)); }
