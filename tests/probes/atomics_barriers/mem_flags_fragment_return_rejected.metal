// EXPECT: error the value "f" returns cannot hold mem_flags
// A colour output is read outside the shader.
#include <metal_stdlib>
using namespace metal;
fragment mem_flags f() {
  return mem_flags::mem_device;
}
