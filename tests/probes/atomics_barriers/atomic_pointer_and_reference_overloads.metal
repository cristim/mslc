// EXPECT: valid
// MSL 6.16: overloads on an atomic pointer and an atomic reference are two functions.
// DISASM: OpAtomicIAdd
// DISASM: OpAtomicISub
#include <metal_stdlib>
using namespace metal;
void f(device atomic_uint* a) { atomic_fetch_add_explicit(a, 1u, memory_order_relaxed); }
void f(device atomic_uint& a) { atomic_fetch_sub_explicit(&a, 1u, memory_order_relaxed); }
kernel void k(device atomic_uint* c [[buffer(0)]], device uint* o [[buffer(1)]], uint i [[thread_position_in_grid]])
{ f(c); f(c[1]); }
