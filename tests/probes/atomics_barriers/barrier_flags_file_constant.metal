// EXPECT: valid
// A file-scope constant folds: buffers (64) and textures (2048), AcquireRelease (8), Device scope.
// DISASM-MATCH: OpControlBarrier %uint_2(_[0-9]+)? %uint_1(_[0-9]+)? %uint_2120(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
constant mem_flags F = mem_flags::mem_device | mem_flags::mem_texture;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(F);
  o[t] = 1.0;
}
