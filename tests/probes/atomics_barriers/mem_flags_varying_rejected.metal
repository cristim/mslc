// EXPECT: error parameter "in" cannot hold mem_flags
// Nor a varying.
#include <metal_stdlib>
using namespace metal;
struct In { float4 p [[position]]; mem_flags f; };
fragment float4 f(In in [[stage_in]]) {
  return in.p;
}
