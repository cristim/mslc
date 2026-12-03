// EXPECT: valid
// A lane or mask that is not a literal is a shuffle inside the quad.
// DISASM: OpGroupNonUniformShuffle
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]]) { data[gid] = quad_shuffle_xor(data[gid], ushort(gid)); }
