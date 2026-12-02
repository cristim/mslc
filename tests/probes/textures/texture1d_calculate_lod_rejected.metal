// EXPECT: error a texture1d has no calculate_clamped_lod
// Negative control: Apple reports "no member named 'calculate_clamped_lod' in texture1d".
fragment float4 texture1d_calculate_lod_rejected(texture1d<float> t [[texture(0)]], sampler s [[sampler(0)]]) {
    return float4(t.calculate_clamped_lod(s, 0.5));
}
