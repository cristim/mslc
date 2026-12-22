// EXPECT: EarlyFragmentTests kept; demotion followed by stores of both colours and the sample mask
#include <metal_stdlib>
using namespace metal;
struct I { float4 p [[position]]; float2 uv; };
struct O { float4 a [[color(0)]]; float4 b [[color(1)]]; uint m [[sample_mask]]; };
[[early_fragment_tests]] fragment O fs(I i [[stage_in]]) { O o; o.a = 1; o.b = 2; o.m = 1u; if (i.p.x > 3) discard_fragment(); return o; }
