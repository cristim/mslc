// EXPECT: error a compound assignment to a mem_flags is not lowered
// |= is not lowered; f = f | g is.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]]) {
  mem_flags f = mem_flags::mem_device;
  f |= mem_flags::mem_threadgroup;
  threadgroup_barrier(f);
}
