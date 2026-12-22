// EXPECT: error is not a member of a device struct of the atomic type
// An atomic_bool member is not an atomic_uint (MSL 2.6).
#include <metal_stdlib>
using namespace metal;
struct S { atomic_bool b; };
void put(device atomic_uint* p) { atomic_store_explicit(p, 9u, memory_order_relaxed); }
kernel void atomic_bool_uint_helper_member_rejected(device S* s [[buffer(0)]]) { put(&s->b); }
