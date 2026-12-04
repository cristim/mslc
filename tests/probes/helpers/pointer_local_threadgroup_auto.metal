// EXPECT: valid
// DISASM: OpAccessChain %_ptr_Workgroup_float
// DISASM-NOT: OpConvertUToPtr
// auto of &tile[1] is a threadgroup pointer local: the Workgroup array plus an int offset.
#include <metal_stdlib>
using namespace metal;
kernel void pointer_local_threadgroup_auto(device float* out [[buffer(0)]], uint l [[thread_position_in_threadgroup]])
{
    threadgroup float tile[4];
    tile[l % 4] = float(l);
    threadgroup_barrier(mem_flags::mem_threadgroup);
    auto p = &tile[1];
    out[l] = p[0];
}
