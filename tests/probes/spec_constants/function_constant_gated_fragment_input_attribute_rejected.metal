// EXPECT: error not lowered on a vertex output or a fragment input
// MSL 5.8.1.3. A gated fragment input would change the stage interface.
#include <metal_stdlib>
using namespace metal;
constant bool g [[function_constant(0)]];
struct I { float4 q [[attribute(0), function_constant(g)]]; };
fragment float4 f(I i [[stage_in]]) { return i.q; }
