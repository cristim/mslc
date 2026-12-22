// EXPECT: error parameter "f" cannot hold mem_flags
// Nor a vertex input.
#include <metal_stdlib>
using namespace metal;
struct In { mem_flags f [[attribute(1)]]; };
vertex float4 v(In f [[stage_in]]) {
  return float4(0.0);
}
