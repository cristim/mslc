// EXPECT: valid
// FLAG: --mask-grid-size
// Refs #562. An explicit specialization is kept apart from its template, whose own body has no barrier.
// DISASM: OpControlBarrier
// DISASM-NOT: OpUGreaterThanEqual
// REFLECT-NOT: grid_size_spec_ids
template <typename T> void sync(T x) {}
template <> void sync<uint>(uint x)
{
	threadgroup_barrier(mem_flags::mem_threadgroup);
}
kernel void k(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	sync(i);
	out[i] = i + 1;
}
