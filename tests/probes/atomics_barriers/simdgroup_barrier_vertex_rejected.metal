// EXPECT: error simdgroup_barrier is only supported in a kernel or fragment function
// MSL 6.10 names no vertex function.
#include <metal_stdlib>
using namespace metal;
vertex float4 v() {
  simdgroup_barrier(mem_flags::mem_device);
  return float4(0.0);
}
