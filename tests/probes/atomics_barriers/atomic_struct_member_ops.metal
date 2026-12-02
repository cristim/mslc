// EXPECT: valid
// An atomic member of a struct in a device buffer is a plain uint in the laid-out struct, and the atomic
// functions take its address (&c->n, &c[i].n, &r.n, an array member element).
// DISASM: OpAtomicIAdd
// DISASM: OpAtomicSMax
// DISASM: OpAtomicCompareExchange
// DISASM-NOT: OpAtomicFAddEXT
#include <metal_stdlib>
using namespace metal;
struct C { atomic_uint n; atomic_int s; uint x; atomic_uint lanes[2]; };
kernel void k(device C* c [[buffer(0)]], device C& r [[buffer(1)]], device uint* o [[buffer(2)]], uint g [[thread_position_in_grid]])
{
	atomic_fetch_add_explicit(&c->n, 1u, memory_order_relaxed);
	atomic_fetch_max_explicit(&c[g].s, -3, memory_order_relaxed);
	atomic_fetch_add_explicit(&r.lanes[g & 1u], 2u, memory_order_relaxed);
	uint e = 0u;
	atomic_compare_exchange_weak_explicit(&r.n, &e, 5u, memory_order_relaxed, memory_order_relaxed);
	o[g] = c[g].x + atomic_load_explicit(&c[g].n, memory_order_relaxed);
}
