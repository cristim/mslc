// ilogb on float, half and their vectors, and on the edge values, against an Apple GPU.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=5 cases=3 elems=512

kernel void ilogb_all(
    device const float* af [[buffer(0)]], device int* oi [[buffer(1)]],
    device const float3* a3 [[buffer(2)]], device int3* o3 [[buffer(3)]],
    device const half* ah [[buffer(4)]], device int* oh [[buffer(5)]],
    device const half3* ah3 [[buffer(6)]], device int3* oh3 [[buffer(7)]],
    uint i [[thread_position_in_grid]]) {
    oi[i] = ilogb(af[i]);
    o3[i] = ilogb(a3[i]);
    oh[i] = ilogb(ah[i]);
    oh3[i] = ilogb(ah3[i]);
}
// The edge values: zeros, infinities, a NaN, the float denormal and normal limits, a half denormal.
kernel void ilogb_edges(device int* o [[buffer(0)]], device int* oh [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    const float f[16] = { 0.0f, -0.0f, INFINITY, -INFINITY, NAN, 1e-40f, -1e-40f, 1.17549435e-38f, 3.4028235e38f,
        1.0f, -1.0f, 0.75f, 1.5f, 8.0f, 1e-10f, 12345.678f };
    const half h[16] = { 0.0h, -0.0h, (half)INFINITY, (half)-INFINITY, (half)NAN, 1e-5h, 6.0e-8h, 6.1035e-5h, 65504.0h,
        1.0h, -1.0h, 0.75h, 1.5h, 8.0h, 1e-3h, 123.5h };
    o[i] = ilogb(f[i % 16]);
    oh[i] = ilogb(h[i % 16]);
}
// The fast and precise variants, on the edge values and random floats.
kernel void ilogb_variants(device const float* a [[buffer(0)]], device int* of [[buffer(1)]],
    device int* op [[buffer(2)]], device int* oe [[buffer(3)]],
    device int* oe2 [[buffer(4)]], uint i [[thread_position_in_grid]]) {
    const float f[8] = { 0.0f, -0.0f, INFINITY, -INFINITY, NAN, 1e-40f, 1.0f, 3.4028235e38f };
    of[i] = fast::ilogb(a[i]);
    op[i] = precise::ilogb(a[i]);
    oe[i] = fast::ilogb(f[i % 8]);
    oe2[i] = precise::ilogb(f[i % 8]);
}
