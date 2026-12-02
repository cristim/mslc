// EXPECT: error calculate_clamped_lod is only available in fragment functions
// Negative control: Apple compiles it in a kernel, but Vulkan's OpImageQueryLod needs derivatives, so mslc
// lowers it in fragment functions only, as dfdx and fwidth.
kernel void texture_calculate_lod_kernel_rejected(texture2d<float> t [[texture(0)]], sampler s [[sampler(0)]],
    device float* o [[buffer(0)]]) {
    o[0] = t.calculate_clamped_lod(s, float2(0.5));
}
