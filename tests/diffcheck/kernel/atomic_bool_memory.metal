// RUN: grid=64 local=16 cases=3
// atomic_bool in device memory and in structs (MSL 2.6, 6.16.4). Every thread has its own elements. The words of w
// keep their input values until they are read, so a word other than 0 or 1 is read too; the bytes around the atomics
// keep theirs, so a wrong offset or stride shows.
#include <metal_stdlib>
using namespace metal;

struct S { char c; atomic_bool b; char d; };
struct A { char c; atomic_bool flags[3]; char d; };
struct O { char a; S inner; char z[13]; };

void set(device atomic_bool& r, bool v) { atomic_store_explicit(&r, v, memory_order_relaxed); }

uint chain(device atomic_bool* p, uint bits)
{
    bool cur = (bits & 2u) != 0u;
    atomic_store_explicit(p, (bits & 1u) != 0u, memory_order_relaxed);
    bool first = atomic_load_explicit(p, memory_order_relaxed);
    bool old = atomic_exchange_explicit(p, cur, memory_order_relaxed);
    // This comparison must fail, and leave the current value in expected.
    bool missed = !cur;
    bool ok = atomic_compare_exchange_weak_explicit(p, &missed, !cur, memory_order_relaxed, memory_order_relaxed);
    // A weak exchange may fail spuriously, so this one retries until it takes.
    bool expected = cur;
    while (!atomic_compare_exchange_weak_explicit(p, &expected, (bits & 4u) != 0u,
        memory_order_relaxed, memory_order_relaxed) && expected == cur) {
    }
    bool last = atomic_load_explicit(p, memory_order_relaxed);
    return (first ? 1u : 0u) + (old ? 2u : 0u) + (ok ? 4u : 0u) + (missed == cur ? 8u : 0u)
        + (expected == cur ? 16u : 0u) + (last ? 32u : 0u);
}

kernel void atomic_bool_memory(device atomic_bool* f [[buffer(0)]], device S* s [[buffer(1)]],
    device A* a [[buffer(2)]], device O* o [[buffer(3)]], device uint* out [[buffer(4)]],
    device atomic_bool* w [[buffer(5)]],
    uint g [[thread_position_in_grid]], uint l [[thread_position_in_threadgroup]])
{
    uint r = chain(&f[g], g);
    r = r * 64u + chain(&s[g].b, g >> 1u);
    r = r * 64u + chain(&a[g].flags[g % 3u], g >> 2u);
    r = r * 64u + chain(&o[g].inner.b, g >> 3u);
    set(a[g].flags[(g + 1u) % 3u], (g & 8u) != 0u);

    threadgroup S rows[16];
    atomic_store_explicit(&rows[l].b, (g & 16u) != 0u, memory_order_relaxed);
    bool held = atomic_exchange_explicit(&rows[l].b, (g & 32u) != 0u, memory_order_relaxed);
    bool now = atomic_load_explicit(&rows[l].b, memory_order_relaxed);
    bool seen = atomic_load_explicit(&w[g], memory_order_relaxed);
    // Its result is not used: on a word of 1 a weak exchange may fail spuriously.
    bool wanted = true;
    atomic_compare_exchange_weak_explicit(&w[g], &wanted, true, memory_order_relaxed, memory_order_relaxed);
    bool had = atomic_exchange_explicit(&w[g], true, memory_order_relaxed);
    out[g * 2u] = r;
    out[g * 2u + 1u] = (held ? 1u : 0u) + (now ? 2u : 0u) + (seen ? 4u : 0u) + (wanted ? 8u : 0u) + (had ? 16u : 0u);
}
