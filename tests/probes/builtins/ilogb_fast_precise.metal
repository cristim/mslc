// EXPECT: valid
// MSL 6.6: fast::ilogb and precise::ilogb are ilogb on float operands, and return int.
// DISASM: OpShiftRightLogical
// DISASM-MATCH: OpSelect %int
// DISASM-MATCH: OpSelect %v3int
#include <metal_stdlib>
using namespace metal;
kernel void k(device int* o [[buffer(0)]], device const float* a [[buffer(1)]], device const float3* v [[buffer(2)]],
    device const half* h [[buffer(3)]]) {
    int3 w = metal::precise::ilogb(v[0]);
    o[0] = fast::ilogb(a[0]) + precise::ilogb(a[1]) + metal::fast::ilogb(h[0]) + w.x;
}
