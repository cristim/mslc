// EXPECT: error redefinition of "k"
// C++17 [dcl.fct]/5: "float v[]" and "float *v" are one parameter type.
#include <metal_stdlib>
using namespace metal;
[[host_name("a")]] kernel void k(constant float* v [[buffer(1)]]) {}
[[host_name("b")]] kernel void k(constant float v[] [[buffer(1)]]) {}
