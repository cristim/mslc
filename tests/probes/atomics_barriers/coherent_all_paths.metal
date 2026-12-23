// EXPECT: valid
// Struct, matrix, bool, packed and vector accesses of device and threadgroup memory all carry the operands.
struct S { float4x4 m; bool b; half h; char c; float3 v; uint n[4]; packed_float3 q; }; kernel void k(coherent device S *a [[buffer(0)]], device bool *b [[buffer(1)]], uint i [[thread_index_in_threadgroup]]) { threadgroup S t[8]; t[i] = a[i]; t[i].v.y = 2; t[i].n[1] += 3; threadgroup_barrier(mem_flags::mem_threadgroup); a[i] = t[i ^ 1]; a[i].q.x = 1; a[i].v.yz = float2(3); a[0].m[1][2] = 3; b[0] = a[0].b; float x; a[0].h = modf(a[0].m[0].x, x); a[0].m[2].y = x; }
// DISASM-NO-MATCH: Aligned [0-9]
