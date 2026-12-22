// EXPECT: error can only take apart an array or a struct, not a vector
//
// A vector is neither an array nor a class, so C++17 cannot decompose it.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_vector_rejected(device float *o [[buffer(0)]])
{
    float2 v = float2(o[0]); auto [a, b] = v; o[0] = a;
}
