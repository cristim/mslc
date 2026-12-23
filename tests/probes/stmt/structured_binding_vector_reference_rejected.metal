// EXPECT: error binds a reference to the components of a vector
//
// A component has no storage of its own to refer to.
#include <metal_stdlib>
using namespace metal;

kernel void structured_binding_vector_reference_rejected(device uint *o [[buffer(0)]])
{
    uint2 v = uint2(o[0]); thread auto& [a, b] = v; v.x = 9u; o[1] = a + b;
}
