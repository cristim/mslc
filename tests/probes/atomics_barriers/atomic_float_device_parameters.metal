// EXPECT: valid
// MSL 6.16: device atomic_float pointer and reference parameters, loads and stores.
// DISASM: OpAtomicLoad
// DISASM: OpAtomicStore
#include <metal_stdlib>
using namespace metal;
float f(device atomic_float* a) { return atomic_load_explicit(a, memory_order_relaxed); }
void g(device atomic_float& a) { atomic_store_explicit(&a, 1.5f, memory_order_relaxed); }
kernel void k(device atomic_float* c [[buffer(0)]], device float* o [[buffer(1)]])
{ g(c[1]); o[0] = f(c + 1); }
