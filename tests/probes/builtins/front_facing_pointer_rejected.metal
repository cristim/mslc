// EXPECT: error parameter "p" is [[front_facing]], which has to be a bool
// MSL 5.2.3.4.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(thread bool *p [[front_facing]]) { return float4(1); }
