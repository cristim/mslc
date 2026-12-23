// EXPECT: error two entry points are named "same"
// MSL 4.1 section 5.1.10. The stages do not make the names different.
#include <metal_stdlib>
using namespace metal;
[[host_name("same")]] vertex float4 v() { return float4(0.0f); }
[[host_name("same")]] fragment float4 f() { return float4(1.0f); }
