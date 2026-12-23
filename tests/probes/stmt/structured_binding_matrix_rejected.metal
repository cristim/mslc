// EXPECT: error can only take apart an array, a struct or a vector, not a matrix
//
// Apple counts one element in a matrix and refuses two names (measured).
#include <metal_stdlib>
using namespace metal;

kernel void structured_binding_matrix_rejected(device uint *o [[buffer(0)]])
{
    float2x2 m(1.0f); auto [a, b] = m; o[0] = uint(a.x + b.x);
}
