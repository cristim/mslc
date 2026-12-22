// EXPECT: valid
// A device atomic_bool pointer local steps with ++ and --, as a statement and in a for header, by the element's
// 4 bytes. p starts at the buffer itself and no access is indexed, so only the steps scale by 4.
// DISASM-MATCH: OpIMul %ulong %[0-9]+ %ulong_4
// DISASM-MATCH: OpSNegate %long
// DISASM-MATCH: OpAtomicStore %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]* %[0-9]+
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_pointer_step(device atomic_bool* f [[buffer(0)]], constant uint& n [[buffer(1)]])
{
    device atomic_bool* p = f;
    ++p;
    atomic_store_explicit(p, true, memory_order_relaxed);
    p++;
    atomic_store_explicit(p, true, memory_order_relaxed);
    p--;
    --p;
    for (uint i = 0u; i < n; ++i, p++) {
        atomic_store_explicit(p, i != 0u, memory_order_relaxed);
    }
}
