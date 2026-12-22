// EXPECT: valid
// FLAG: --mask-grid-size
// Refs #562. A thread that returned before the barrier would leave the rest of its workgroup waiting.
// DISASM: OpControlBarrier
// DISASM-NOT: OpUGreaterThanEqual
// REFLECT-NOT: grid_size_spec_ids
template <typename T> void sync(T x)
{
	threadgroup_barrier(mem_flags::mem_device);
}
kernel void k(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	sync(1u);
	out[i] = i + 1;
}
