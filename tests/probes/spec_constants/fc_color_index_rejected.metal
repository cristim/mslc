// EXPECT: error [[color]] with an index from a function constant is not lowered: a Location is a literal
// MSL 5.8.1.5. A colour output has a fixed Location.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
struct Out { float4 a [[color(c)]]; };
fragment Out f() { return { float4(1) }; }
