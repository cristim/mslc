// EXPECT: error is a name of the structured binding "[make, b]" and cannot appear in its initialiser
//
// The name is in scope in the initialiser, where it hides the function.
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };
P make(uint k){ return P{ k, k }; }
kernel void structured_binding_callee_name_rejected(device uint *o [[buffer(0)]])
{
    auto [make, b] = make(o[0]); o[1] = make + b;
}
