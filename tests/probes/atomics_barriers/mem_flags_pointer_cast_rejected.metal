// EXPECT: error the pointee of a pointer cast cannot hold mem_flags
// A cast would let the shader write mslc values into a buffer.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]]) {
  *(device mem_flags*)o = mem_flags::mem_device;
}
