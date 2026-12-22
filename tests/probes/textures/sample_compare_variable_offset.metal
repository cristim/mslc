// EXPECT: valid
// DISASM-MATCH: OpImageQuerySizeLod
// DISASM-MATCH: OpImageSampleDrefExplicitLod .* Grad
//
// A texel offset that is computed, as the loop variables of a filter that averages the neighbours of a texel are, is
// not a constant, which Vulkan's ConstOffset needs. The sample moves the coordinate by the offset in texels instead.
constexpr sampler shadowSampler(coord::normalized, filter::linear, compare_func::less);

fragment float4 sample_compare_variable_offset(float4 position [[position]], depth2d<float> shadowMap [[texture(0)]])
{
    float sum = 0.0;
    for (int x = -1; x <= 1; ++x) {
        for (int y = -1; y <= 1; ++y) {
            sum += shadowMap.sample_compare(shadowSampler, position.xy, position.z, int2(x, y));
        }
    }
    return float4(sum / 9.0);
}
