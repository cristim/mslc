// EXPECT error has [[function_constant]] (the only reachable form: the parser refuses it without [[color]] or [[sample_mask]])
#include <metal_stdlib>
using namespace metal;
constant bool c [[function_constant(0)]];
struct R { texture2d<float> t; float4 k [[color(0), function_constant(c)]]; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.k; }
