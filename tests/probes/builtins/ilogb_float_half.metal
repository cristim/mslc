// EXPECT: valid
// ilogb reads the exponent field: a shift, a mask and the bias, on float and (widened) half, every width.
// DISASM: OpShiftRightLogical
// DISASM: OpISub
// DISASM-MATCH: OpSelect %v3int
kernel void k(device int* o [[buffer(0)]], device const float* a [[buffer(1)]],
    device const half3* h [[buffer(2)]], uint t [[thread_position_in_grid]]) {
    int3 v = ilogb(h[t]);
    o[t] = ilogb(a[t]) + ilogb((half)a[t]) + v.x + v.y + v.z + ilogb(float2(a[t], 2.0f)).y;
}
