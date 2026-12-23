// EXPECT: valid
// DISASM: OpAtomicIAdd %uint
// DISASM: OpAtomicISub %uint
//
// MSL 4: overloads that differ only in the atomic pointer's address space each take their own.
#include <metal_stdlib>
using namespace metal;
void f(device atomic_uint* a) { atomic_fetch_add_explicit(a, 1u, memory_order_relaxed); }
void f(threadgroup atomic_uint* a) { atomic_fetch_sub_explicit(a, 1u, memory_order_relaxed); }
kernel void atomic_address_space_overload(device atomic_uint* p [[buffer(0)]])
{
    threadgroup atomic_uint total;
    threadgroup atomic_uint bins[2];
    f(p);
    f(&total);
    f(&bins[1]);
}
