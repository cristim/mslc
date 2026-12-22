// MS-01 request: threadgroup_barrier in a fragment function
fragment float4 f(){threadgroup_barrier(mem_flags::mem_none); return 1;}
