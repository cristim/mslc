// EXPECT: error has no memory layout
#include <metal_stdlib>
using namespace metal;
struct R { float4 position [[position]]; texture2d<float> a; };
fragment float4 f(R in [[stage_in]]) { return in.position; }
