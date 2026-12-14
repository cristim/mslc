// EXPECT: valid
//
// Apple gives 8 for sizeof of a sampler parameter. A resource has no type the parser records, so an array length
// from its size waits for lowering: 8 floats.
kernel void sizeof_name_sampler_parameter(device float *out [[buffer(0)]],
    sampler smp [[sampler(0)]])
{
    float a[sizeof(smp)];
    static_assert(sizeof(a) == 32, "eight floats");
    a[7] = 1.0f;
    out[0] = a[7];
}
