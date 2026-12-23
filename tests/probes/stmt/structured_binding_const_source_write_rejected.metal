// EXPECT: error cannot store through "a", which is in the constant address space or declared const
//
// auto deduces const from a const source.
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };

kernel void structured_binding_const_source_write_rejected(device uint *o [[buffer(0)]])
{
    const P p = { o[0], 2u }; thread auto& [a, b] = p; a = 9u; o[1] = a + b;
}
