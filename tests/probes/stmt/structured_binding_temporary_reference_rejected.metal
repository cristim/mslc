// EXPECT: error declared with auto& and cannot bind to a temporary
//
// A non-const lvalue reference does not bind a prvalue.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
kernel void structured_binding_temporary_reference_rejected(device float *o [[buffer(0)]])
{
    thread auto& [a, b] = P{ o[0], 1 }; o[0] = a;
}
