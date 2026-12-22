// EXPECT: [[stage_in]] ushort layer and viewport index: OpSDiv %int, unchanged from master
#include <metal_stdlib>
using namespace metal;
struct I { float4 p [[position]]; ushort v [[viewport_array_index]]; ushort r [[render_target_array_index]]; };
fragment float4 fs(I i [[stage_in]]) { return float4((i.v - 5) / 2, (i.r - 5) / 2, 0, 1); }
