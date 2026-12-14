// EXPECT: valid
//
// The address of a texture or a sampler is a pointer like any other, 8 bytes aligned to 8, in Apple and here.
constexpr sampler fixed(coord::normalized);

kernel void alignof_address_of_resource(device float *out [[buffer(0)]], texture2d<float> tex [[texture(0)]],
    sampler smp [[sampler(0)]], uint i [[thread_position_in_grid]])
{
    static_assert(alignof(&tex) == 8 && alignof(&smp) == 8 && alignof(&fixed) == 8, "alignment");
    static_assert(sizeof(&tex) == 8 && sizeof(&smp) == 8 && sizeof(&fixed) == 8, "size");
    out[i] = tex.sample(smp, float2(0.5f)).x + tex.sample(fixed, float2(0.5f)).y;
}
