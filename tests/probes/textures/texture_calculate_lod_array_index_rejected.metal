// EXPECT: error calculate_clamped_lod takes a sampler and a coordinate (no array index)
// Negative control: Apple has no overload with the array index ("no matching member function").
fragment float4 texture_calculate_lod_array_index_rejected(texture2d_array<float> t [[texture(0)]],
    sampler s [[sampler(0)]]) {
    return float4(t.calculate_clamped_lod(s, float2(0.5), 1u));
}
