// EXPECT: valid
// MSL 6.16.1 (Table 6.26) and 6.16.4.1 to 6.16.4.2: acquire on a load and release on a store. The semantics are
// the order (acquire 2, release 4) with the memory mem_flags names (buffers 64, threadgroup 256, textures 2048),
// and all three without mem_flags. A device atomic has Device scope and a threadgroup one Workgroup scope.
// DISASM-MATCH: OpAtomicStore %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_2372(_[0-9]+)?
// DISASM-MATCH: OpAtomicStore %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_68(_[0-9]+)?
// DISASM-MATCH: OpAtomicStore %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_260(_[0-9]+)?
// DISASM-MATCH: OpAtomicStore %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_0(_[0-9]+)?
// DISASM-MATCH: OpAtomicLoad %uint %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_2370(_[0-9]+)?
// DISASM-MATCH: OpAtomicLoad %uint %[A-Za-z0-9_]+ %uint_1(_[0-9]+)? %uint_322(_[0-9]+)?
// DISASM-MATCH: OpAtomicLoad %uint %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_258(_[0-9]+)?
// DISASM-MATCH: OpAtomicLoad %uint %[A-Za-z0-9_]+ %uint_2(_[0-9]+)? %uint_0(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void atomic_order_load_store_semantics(device atomic_uint* d [[buffer(0)]], device uint* out [[buffer(1)]])
{
    threadgroup atomic_uint t;
    atomic_store_explicit(d, 1u, memory_order_release);
    atomic_store_explicit(d, 2u, memory_order::memory_order_release, mem_flags::mem_device);
    atomic_store_explicit(&t, 3u, metal::memory_order_release, mem_flags::mem_threadgroup);
    atomic_store_explicit(&t, 4u, memory_order_relaxed, mem_flags::mem_threadgroup);
    out[0] = atomic_load_explicit(d, memory_order_acquire);
    out[1] = atomic_load_explicit(d, memory_order_acquire, mem_flags::mem_device | mem_flags::mem_threadgroup);
    out[2] = atomic_load_explicit(&t, memory_order_acquire, mem_flags::mem_threadgroup);
    out[3] = atomic_load_explicit(&t, memory_order_acquire, mem_flags::mem_none);
}
