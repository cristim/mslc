// EXPECT: valid
// The quad reductions are clustered reductions over clusters of four, which needs GroupNonUniformClustered.
// DISASM: OpCapability GroupNonUniformClustered
// DISASM: OpGroupNonUniformFAdd %float %uint_3 ClusteredReduce
#include <metal_stdlib>
using namespace metal;
kernel void quad_clustered(device float* data [[buffer(0)]], uint gid [[thread_position_in_grid]])
{
    data[gid] = quad_sum(data[gid]);
}
