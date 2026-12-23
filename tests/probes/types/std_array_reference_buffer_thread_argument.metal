// EXPECT: error is not in the device address space
// A device reference does not bind a local.
#include <metal_stdlib>
using namespace metal;
struct S { array<uint, 4> v; };
static void put(device array<uint, 4> &r) { r[0] = 1; }
kernel void k(device uint *o [[buffer(0)]]) { array<uint, 4> a = {}; put(a); o[0] = a[0]; }
