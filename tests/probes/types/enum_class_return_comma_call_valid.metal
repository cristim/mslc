// EXPECT: valid
// The type of the overloaded call that ends a returned comma is not needed to return it.
#include <metal_stdlib>
using namespace metal;
enum E { a = 2, b };
template <typename T> constexpr T f(T x) { return x; }
enum class F : uint { x };
F pick(int v) { return F::x; }
int pick(float v) { return 3; }
int g(int v) { return v++, pick(1.0f); }
kernel void k(device int* o [[buffer(0)]]) { o[0] = g(o[1]); }
