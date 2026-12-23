// EXPECT: error the attribute "bufer" cannot be written here
// The same beside a dependent alignas.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct alignas(sizeof(T)) [[bufer(1)]] A { T a; };
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
