// EXPECT: valid
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFunctionParameter %_ptr_PhysicalStorageBuffer_uint
// DISASM-MATCH-CAPTURED: OpAtomicIAdd %uint $1 %
//
// MSL 2.6, 6.16: a helper takes a device atomic pointer, and the atomic function works on that address:
// the parameter itself, with no copy. Two different objects go through the one helper.
#include <metal_stdlib>
using namespace metal;
void bump(device atomic_uint* a) { atomic_fetch_add_explicit(a, 1u, memory_order_relaxed); }
kernel void atomic_device_pointer_helper(device atomic_uint* p [[buffer(0)]],
    device atomic_uint* q [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    bump(p);
    bump(q);
    bump(&p[i]);
    bump(q + 1);
    bump(i > 0u ? p : q);
}
