// EXPECT: error a buffer cannot hold mem_flags
// The host would see mslc's own values: the specification gives mem_flags none.
#include <metal_stdlib>
using namespace metal;
kernel void k(device mem_flags* o [[buffer(0)]]) {
  o[0] = mem_flags::mem_device;
}
