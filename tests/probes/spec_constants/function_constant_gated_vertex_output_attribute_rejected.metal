// EXPECT: error not lowered on a vertex output or a fragment input
// MSL 5.8.1.6. A gated field of a returned struct would change the stage interface.
#include <metal_stdlib>
using namespace metal;
constant bool g [[function_constant(0)]];
struct O { float4 p [[position]]; float4 q [[attribute(0), function_constant(g)]]; };
vertex O v() { return { float4(0), float4(1) }; }
