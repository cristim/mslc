// EXPECT: error pack_float_to_unorm565 takes a float3
kernel void k(device ushort* o [[buffer(0)]], device float4* f [[buffer(1)]]) {
    o[0] = pack_float_to_unorm565(f[0]);
}
