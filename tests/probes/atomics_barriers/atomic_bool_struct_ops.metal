// EXPECT: valid
// MSL 2.6: atomic_bool members of device and threadgroup structs take the atomic functions, and &s.member of a
// device struct is a helper argument, as for atomic_uint members.
// DISASM-MATCH: OpAtomicStore %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]* %[0-9]+
// DISASM-MATCH: OpAtomicStore %[0-9]+ %uint_2[_0-9]* %uint_0[_0-9]* %[0-9]+
// DISASM-MATCH: OpAtomicLoad %uint %[0-9]+ %uint_2[_0-9]* %uint_0[_0-9]*
// DISASM-MATCH: OpAtomicExchange %uint %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]*
// DISASM-MATCH: OpAtomicCompareExchange %uint %[0-9]+ %uint_2[_0-9]* %uint_0[_0-9]* %uint_0[_0-9]*
#include <metal_stdlib>
using namespace metal;
struct S { atomic_bool b; atomic<bool> many[2]; };
struct O { S rows[2]; };
void put(device atomic_bool* p) { atomic_store_explicit(p, true, memory_order_relaxed); }
kernel void atomic_bool_struct_ops(device S* s [[buffer(0)]], device O& o [[buffer(1)]], device uint* out [[buffer(2)]],
    uint g [[thread_position_in_grid]])
{
    threadgroup O shared_rows;
    atomic_store_explicit(&shared_rows.rows[g & 1u].b, true, memory_order_relaxed);
    bool a = atomic_load_explicit(&shared_rows.rows[g & 1u].many[1], memory_order_relaxed);
    bool expected = true;
    atomic_compare_exchange_weak_explicit(&shared_rows.rows[1].b, &expected, false,
        memory_order_relaxed, memory_order_relaxed);
    atomic_store_explicit(&s->b, a, memory_order_relaxed);
    bool b = atomic_exchange_explicit(&o.rows[1].many[g & 1u], expected, memory_order_relaxed);
    put(&s[g].b);
    put(&s[g].many[1]);
    out[g] = b ? 1u : 0u;
}
