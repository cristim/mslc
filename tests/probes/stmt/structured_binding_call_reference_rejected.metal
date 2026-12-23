// EXPECT: error binds a reference to what a call returns by reference, and mslc has no address for it
//
// mslc reads a returned reference as a value, so a binding to it would be a copy.
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };
thread P& pick(thread P& p){ return p; }
kernel void structured_binding_call_reference_rejected(device uint *o [[buffer(0)]])
{
    P p = { o[0], 2u }; thread auto& [a, b] = pick(p); a = 9u; o[1] = p.a + b;
}
