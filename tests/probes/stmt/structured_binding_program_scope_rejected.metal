// EXPECT: error a structured binding at program scope is not lowered
//
// mslc lowers bindings as locals only.
#include <metal_stdlib>
using namespace metal;
struct P { float a; int b; };
constant P kP = { 1, 2 };
auto [a, b] = kP;
kernel void structured_binding_program_scope_rejected(device float *o [[buffer(0)]])
{
    o[0] = a;
}
