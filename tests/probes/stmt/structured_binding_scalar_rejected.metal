// EXPECT: error can only take apart an array, a struct or a vector, not this type
//
// A scalar cannot be decomposed ([dcl.struct.bind]).
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_scalar_rejected(device float *o [[buffer(0)]])
{
    auto [a] = o[0]; o[0] = a;
}
