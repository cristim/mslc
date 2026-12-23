// EXPECT: error has 2 names, but what it takes apart has 1 (a metal::array is one member, its C array)
//
// Apple refuses it too (measured).
#include <metal_stdlib>
using namespace metal;

kernel void structured_binding_metal_array_names_rejected(device uint *o [[buffer(0)]])
{
    array<uint, 2> r = { o[0], 4u }; auto [x, y] = r; o[1] = x + y;
}
