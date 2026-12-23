// The type of the arm not taken keeps its enum: the call in it picks the overload of the enum, a float.
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;

enum E { A = 5 };
constexpr float f(E) { return 0.5f; }
constexpr int f(int) { return 1; }
constexpr float g(bool c) { return (c ? 1 : f(A)) / 2; }
static_assert(g(true) == 0.5f, "enum overload in the arm not taken");
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
