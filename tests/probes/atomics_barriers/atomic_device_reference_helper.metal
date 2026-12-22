// EXPECT: valid
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFunctionParameter %_ptr_PhysicalStorageBuffer_uint
// DISASM-MATCH-CAPTURED: OpAtomicIAdd %uint $1 %
//
// MSL 2.6: a device atomic reference parameter is the address of the atomic it binds: an element, *p, a
// struct member, or a reference passed on by a second helper.
#include <metal_stdlib>
using namespace metal;
struct Counter { uint pad; atomic_uint n; };
void bump(device atomic_uint& a) { atomic_fetch_add_explicit(&a, 1u, memory_order_relaxed); }
void nested(device atomic_uint& a) { bump(a); }
kernel void atomic_device_reference_helper(device atomic_uint* p [[buffer(0)]],
    device Counter* c [[buffer(1)]], device uint* out [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    bump(p[i]);
    nested(*p);
    nested(c->n);
    bump(c[1].n);
    device atomic_uint& r = p[1];
    bump(r);
    out[i] = atomic_load_explicit(&r, memory_order_relaxed);
}
