// EXPECT: error reference type must have explicit address space qualifier
//
// Apple refuses auto&& without one (measured).
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };
kernel void structured_binding_forwarding_no_address_space_rejected(device uint *o [[buffer(0)]])
{
    P p = { o[0], 2u }; auto&& [a, b] = p; o[1] = a + b;
}
