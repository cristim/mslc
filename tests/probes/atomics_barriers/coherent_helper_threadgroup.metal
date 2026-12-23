// EXPECT: valid
// A helper's threadgroup accesses are non-private.
uint f(threadgroup uint *t, uint i) { t[i] = i; threadgroup_barrier(mem_flags::mem_threadgroup); return t[i ^ 1]; } kernel void k(coherent device uint *a [[buffer(0)]], uint i [[thread_index_in_threadgroup]]) { threadgroup uint t[64]; a[i] = f(t, i); }
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ NonPrivatePointer
