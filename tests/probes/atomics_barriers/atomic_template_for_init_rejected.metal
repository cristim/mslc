// EXPECT: error a local atomic
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]]) {
  for (atomic<uint> a; ; ) { o[0] = 1; break; }
}
