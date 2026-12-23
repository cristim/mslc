// An enum argument also finds the functions of the enum's namespace, which is not guessed at.
// EXPECT: error argument-dependent lookup of "h" is not evaluated in a constant
#include <metal_stdlib>
using namespace metal;

namespace N { enum E { A }; constexpr int h(E) { return 5; } }
constexpr int h(int) { return 6; }
kernel void k(device int* o [[buffer(0)]]) { int a[h(N::A)]; a[0] = 1; o[0] = a[0]; }
