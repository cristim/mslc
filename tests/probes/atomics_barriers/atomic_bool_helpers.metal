// EXPECT: valid
// MSL 2.6: atomic_bool behind the helper pointer and reference forms, beside atomic_uint overloads of the same
// names, which have the same storage type and must stay apart.
// DISASM-MATCH: OpAtomicStore %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-MATCH: OpSelect %uint %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_0(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
void put(threadgroup atomic_bool* p) { atomic_store_explicit(p, true, memory_order_relaxed); }
void put(threadgroup atomic_uint* p) { atomic_store_explicit(p, 9u, memory_order_relaxed); }
bool get(threadgroup atomic_bool& r) { return atomic_load_explicit(&r, memory_order_relaxed); }
uint get(threadgroup atomic_uint& r) { return atomic_load_explicit(&r, memory_order_relaxed); }
kernel void atomic_bool_helpers(device uint* out [[buffer(0)]], uint l [[thread_index_in_threadgroup]])
{
    threadgroup atomic_bool flags[4];
    threadgroup atomic_uint counts[4];
    threadgroup atomic_bool flag;
    put(&flags[l & 3u]);
    put(&counts[l & 3u]);
    put(&flag);
    put(flags + 1);
    out[l] = (get(flags[l & 3u]) ? 1u : 0u) + (get(flag) ? 2u : 0u) + get(counts[l & 3u]);
}
