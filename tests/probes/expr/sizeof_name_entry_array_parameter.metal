// EXPECT: valid
//
// sizeof of an array parameter is that of the pointer it decays to, also where the parser needs the value.
kernel void sizeof_name_entry_array_parameter(device float in[], device float *out [[buffer(1)]])
{
    float a[sizeof(in)];
    static_assert(sizeof(a) == 32, "eight floats");
    a[0] = in[0];
    out[0] = a[0];
}
