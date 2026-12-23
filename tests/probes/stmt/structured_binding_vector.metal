// EXPECT: valid
//
// A vector and a packed vector are taken apart by component (Apple compiles it; values not measured).
// DISASM: OpStore
#include <metal_stdlib>
using namespace metal;

kernel void structured_binding_vector(device uint *o [[buffer(0)]])
{
    uint2 v = uint2(o[0]); auto [x, y] = v; x += 1u; packed_uint3 w = uint3(o[1]); const auto [a, b, c] = w;
    o[2] = x + y + v.x + a + b + c + uint(sizeof(x));
}
