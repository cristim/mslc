// EXPECT: error redefinition of "f"
// C++: neither the stage nor the return type makes an overload.
#include <metal_stdlib>
using namespace metal;
[[host_name("f_compute")]] kernel void f(constant float4* c [[buffer(0)]]) {}
[[host_name("f_fragment")]] fragment float4 f(constant float4* c [[buffer(0)]]) { return c[0]; }
