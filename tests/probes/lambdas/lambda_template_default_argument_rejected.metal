// EXPECT: error a lambda in a function template outside its body
#include <metal_stdlib>
using namespace metal;
template <typename T> T f(T x, T y = [](T a) { return a * T(3); }(T(2))) { return x + y; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = f(1u); }
