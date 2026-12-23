// EXPECT: valid
// MSL 2.6: device atomic_bool pointers and references as helper arguments, pointer and reference locals, and
// the const and constant forms, wherever an atomic_uint goes. Overloads tell atomic_bool from atomic_uint.
// DISASM-MATCH: OpAtomicStore %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]* %[0-9]+
// DISASM-MATCH: OpAtomicLoad %uint %[0-9]+ %uint_1[_0-9]* %uint_0[_0-9]*
// DISASM-MATCH: OpReturnValue %uint_2[_0-9]*
// DISASM-MATCH: OpReturnValue %uint_1[_0-9]*
#include <metal_stdlib>
using namespace metal;
void put(device atomic_bool* p, bool v) { atomic_store_explicit(p, v, memory_order_relaxed); }
void putr(device atomic_bool& r) { atomic_store_explicit(&r, true, memory_order_relaxed); }
bool get(const device atomic_bool* p) { return atomic_load_explicit(p, memory_order_relaxed); }
uint which(device atomic_uint* p) { return 1u; }
uint which(device atomic_bool* p) { return 2u; }
kernel void atomic_bool_device_helpers(device atomic_bool* f [[buffer(0)]], device atomic_uint* n [[buffer(1)]],
    const device atomic_bool* c [[buffer(2)]], constant atomic_bool* k [[buffer(3)]],
    device uint* out [[buffer(4)]], uint g [[thread_position_in_grid]])
{
    put(f, true);
    put(&f[g], false);
    put(f + 2, g == 0u);
    putr(f[g]);
    device atomic_bool* p = &f[1];
    p += 1;
    put(p, true);
    device atomic_bool& r = f[g];
    atomic_store_explicit(&r, false, memory_order_relaxed);
    putr(r);
    out[0] = which(f);
    out[1] = which(&n[g]);
    out[g] = (get(f) ? 1u : 0u) + (get(c) ? 2u : 0u);
}
