// EXPECT: error pack_float_to_snorm10a2
// Metal 4 only: Apple under metal3.1 reports the name undeclared.
kernel void k(device uint* o [[buffer(0)]], device float4* f [[buffer(1)]]) {
    o[0] = pack_float_to_snorm10a2(f[0]);
}
