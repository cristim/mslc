// EXPECT: valid
//
// Apple gives 8 for sizeof of a texture parameter. A resource has no type the parser records, so an array length
// from its size waits for lowering, which sizes the handle: 8 floats.
kernel void sizeof_name_texture_parameter(device float *out [[buffer(0)]],
    texture2d<float> tex [[texture(0)]])
{
    float a[sizeof(tex)];
    static_assert(sizeof(a) == 32, "eight floats");
    a[7] = 1.0f;
    out[0] = a[7];
}
