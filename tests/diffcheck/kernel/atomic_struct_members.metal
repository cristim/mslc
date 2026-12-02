// RUN: grid=64 local=16 cases=3
// Atomic members of structs in device buffers: a shared struct reduced by every invocation (commutative ops), and
// a per-invocation element of a struct array exercising every operation on its own slots, plus an array member.
#include <metal_stdlib>
using namespace metal;

struct Totals { atomic_uint sum; atomic_int low; atomic_uint bits; atomic_uint mask; atomic_uint hi; };
struct Slot { uint tag; atomic_uint u; atomic_int i; atomic_uint lanes[3]; };

kernel void atomic_struct_members(
    device Totals& totals [[buffer(0)]],
    device Slot* slots [[buffer(1)]],
    device uint* out [[buffer(2)]],
    uint g [[thread_position_in_grid]])
{
    atomic_fetch_add_explicit(&totals.sum, g + 1u, memory_order_relaxed);
    atomic_fetch_min_explicit(&totals.low, -int(g) - 10, memory_order_relaxed);
    atomic_fetch_or_explicit(&totals.bits, 1u << (g & 15u), memory_order_relaxed);
    atomic_fetch_and_explicit(&totals.mask, ~(1u << (g & 7u)), memory_order_relaxed);
    atomic_fetch_max_explicit(&totals.hi, 0x80000000u + g, memory_order_relaxed);

    device Slot& s = slots[g];
    atomic_store_explicit(&s.u, g * 3u, memory_order_relaxed);
    atomic_store_explicit(&s.i, -int(g), memory_order_relaxed);
    atomic_fetch_add_explicit(&s.u, 5u, memory_order_relaxed);
    atomic_fetch_sub_explicit(&s.i, 2, memory_order_relaxed);
    uint old_u = atomic_exchange_explicit(&s.u, g ^ 0x55u, memory_order_relaxed);
    uint expected = g ^ 0x55u;
    bool hit = atomic_compare_exchange_weak_explicit(&s.u, &expected, 99u, memory_order_relaxed, memory_order_relaxed);
    uint miss = 12345u;
    atomic_compare_exchange_weak_explicit(&slots[g].u, &miss, 7u, memory_order_relaxed, memory_order_relaxed);
    atomic_fetch_xor_explicit(&slots[g].lanes[g % 3u], g + 1u, memory_order_relaxed);
    atomic_fetch_max_explicit(&slots[g].lanes[0], 0x80000000u + g, memory_order_relaxed);
    atomic_fetch_min_explicit(&slots[g].lanes[1], 5u, memory_order_relaxed);
    out[g] = old_u + (hit ? 1u : 0u) + miss
        + atomic_load_explicit(&slots[g].lanes[0], memory_order_relaxed)
        + uint(atomic_load_explicit(&s.i, memory_order_relaxed));
}
