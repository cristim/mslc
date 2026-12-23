// EXPECT: valid
// DISASM: OpAtomicLoad
// DISASM: OpAtomicStore
//
// MSL 2.6, 6.16.4: a local pointer to a device atomic, from a buffer, a step, a member and another local,
// volatile or not, is the address the atomic functions take.
#include <metal_stdlib>
using namespace metal;
struct Counter { atomic_int n; };
kernel void atomic_device_pointer_local(device atomic_int* p [[buffer(0)]], device Counter* c [[buffer(1)]],
    device int* out [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    volatile device atomic_int* q = p + 1;
    atomic_store_explicit(q, 1, memory_order_relaxed);
    auto r = q;
    ++r;
    device atomic_int* m = &c->n;
    atomic_fetch_add_explicit(m, 1, memory_order_relaxed);
    const device atomic_int* k = &q[2];
    out[i] = atomic_load_explicit(q, memory_order_relaxed) + atomic_load_explicit(r, memory_order_relaxed)
        + atomic_load_explicit(k, memory_order_relaxed) + atomic_load_explicit(p + i, memory_order_relaxed);
}
