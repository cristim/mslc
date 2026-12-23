// EXPECT: error redefinition of a default argument
// C++17 [dcl.fct.default]: a default argument is given by one declaration only.
#include <metal_stdlib>
using namespace metal;
template<typename T> int f(T, int = 1);
template<typename T> int f(T, int = 1) { return 0; }
kernel void k(device int* o [[buffer(0)]]) { o[0] = f(1); }
