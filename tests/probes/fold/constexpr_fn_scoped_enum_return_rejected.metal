// A scoped enum is not returned as an int without a cast.
// EXPECT: error a value is converted to or from an enum without a cast
#include <metal_stdlib>
using namespace metal;

enum class E { A = 5 };
constexpr int f() { return E::A; }
kernel void k(device int* o [[buffer(0)]]) { int a[f()]; a[0] = 1; o[0] = a[0]; }
