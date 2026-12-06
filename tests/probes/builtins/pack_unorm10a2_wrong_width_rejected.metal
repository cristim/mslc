// EXPECT: error pack_float_to_unorm10a2 takes a float4
// Apple: "no matching function for call to 'pack_float_to_unorm10a2'".
kernel void k(device uint* o [[buffer(0)]], device float3* f [[buffer(1)]]) {
    o[0] = pack_float_to_unorm10a2(f[0]);
}
