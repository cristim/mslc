// MS-01 request: simdgroup_barrier in a fragment function
fragment float4 f(){simdgroup_barrier(mem_flags::mem_none); return 1;}
