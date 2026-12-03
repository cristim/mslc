// EXPECT: valid
// The rotates and fills are a shuffle from a lane computed inside the group; only Shuffle is needed.
// DISASM: OpCapability GroupNonUniformShuffle
// DISASM-NOT: OpGroupNonUniformRotateKHR
#include <metal_stdlib>
using namespace metal;
kernel void simd_rotate_fill(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
    float x = data[gid];
    data[gid] = simd_shuffle_rotate_down(x, 1) + simd_shuffle_rotate_up(x, 2)
        + simd_shuffle_and_fill_down(x, x * 2.0f, 1) + simd_shuffle_and_fill_up(x, x * 2.0f, 1, 4);
}
