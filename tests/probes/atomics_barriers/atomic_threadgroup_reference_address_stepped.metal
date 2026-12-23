// EXPECT: valid
// MSL 4.3: the address of a threadgroup atomic reference is stepped.
// DISASM: OpAtomicIAdd
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	threadgroup atomic_uint bins[4];
	threadgroup atomic_uint& r = bins[1];
	atomic_fetch_add_explicit(&r + 1, 1u, memory_order_relaxed);
	o[i] = atomic_load_explicit(&bins[2], memory_order_relaxed);
}
