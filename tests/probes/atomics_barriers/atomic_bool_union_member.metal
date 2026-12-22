// EXPECT: valid
// An atomic_bool in an anonymous union takes 4 bytes, and the atomic functions reach it as they do an atomic_uint.
// DISASM-MATCH: OpAtomicStore %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]* %[0-9]+
#include <metal_stdlib>
using namespace metal;
struct S { char c; union { atomic_bool b; uint u; }; };
static_assert(sizeof(S) == 8, "union");
kernel void atomic_bool_union_member(device S* s [[buffer(0)]])
{
    atomic_store_explicit(&s->b, true, memory_order_relaxed);
}
