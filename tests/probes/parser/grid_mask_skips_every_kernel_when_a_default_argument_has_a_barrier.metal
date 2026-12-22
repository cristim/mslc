// EXPECT: valid
// FLAG: --mask-grid-size
// Refs #562. The default argument is evaluated at the call.
// DISASM: OpControlBarrier
// DISASM-NOT: OpUGreaterThanEqual
// REFLECT-NOT: grid_size_spec_ids
uint f(uint x = (threadgroup_barrier(mem_flags::mem_threadgroup), 1u))
{
	return x;
}
kernel void k(device uint* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	out[i] = f();
}
