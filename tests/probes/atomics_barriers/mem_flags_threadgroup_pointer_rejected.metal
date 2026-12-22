// EXPECT: error parameter "t" cannot hold mem_flags
// Threadgroup memory the host sizes is part of the interface.
#include <metal_stdlib>
using namespace metal;
kernel void k(threadgroup mem_flags* t [[threadgroup(0)]]) {
  t[0] = mem_flags::mem_device;
}
