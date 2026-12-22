// EXPECT error (atomic_bool behind a constant pointer and a device helper parameter)
#include <metal_stdlib>
using namespace metal;
bool get(const device atomic_bool* p) { return atomic_load_explicit(p, memory_order_acquire); }
kernel void q13(const device atomic_bool* d [[buffer(0)]], device uint* o [[buffer(1)]]) { o[0] = get(d); }
