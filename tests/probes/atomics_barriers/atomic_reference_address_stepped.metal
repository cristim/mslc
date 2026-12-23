// EXPECT: valid
// MSL 4.3: the address of a device atomic reference initialises a pointer and is stepped.
// DISASM: OpAtomicIAdd
#include <metal_stdlib>
using namespace metal;
void f(device atomic_uint& r)
{
	device atomic_uint* p = &r;
	atomic_fetch_add_explicit(p, 1u, memory_order_relaxed);
	atomic_fetch_add_explicit(&r + 1, 1u, memory_order_relaxed);
}
kernel void k(device atomic_uint* c [[buffer(0)]], device uint* o [[buffer(1)]], uint i [[thread_position_in_grid]])
{ f(c[1]); }
