// EXPECT: valid
// The host sizes a threadgroup argument from element_size: 4 for atomic_bool, and 12 for a struct of a char, an
// atomic_bool and a char (Apple's sizeof).
// REFLECT: "metal_index": 0, "spec_id": 3, "element_size": 4
// REFLECT: "metal_index": 1, "spec_id": 4, "element_size": 12
// DISASM-MATCH: OpAtomicStore %[0-9]+ %uint_2[_0-9]* %uint_0[_0-9]* %[0-9]+
// DISASM-MATCH: OpAtomicLoad %uint %[0-9]+ %uint_2[_0-9]* %uint_0[_0-9]*
#include <metal_stdlib>
using namespace metal;
struct S { char c; atomic_bool b; char d; };
void put(threadgroup atomic_bool* p) { atomic_store_explicit(p, true, memory_order_relaxed); }
kernel void atomic_bool_threadgroup_arguments(threadgroup atomic_bool* f [[threadgroup(0)]],
    threadgroup S* s [[threadgroup(1)]], device uint* out [[buffer(0)]], uint l [[thread_index_in_threadgroup]])
{
    atomic_store_explicit(&f[l], false, memory_order_relaxed);
    put(&f[l]);
    atomic_store_explicit(&s[l].b, true, memory_order_relaxed);
    out[l] = atomic_load_explicit(f, memory_order_relaxed) ? 1u : 0u;
}
