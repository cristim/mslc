// EXPECT: valid
//
// A local of an inner block that hides an entry point's array parameter is an ordinary
// local: sizeof(in + in) is the 2 of a half. Apple accepts it.
kernel void sizeof_expression_local_hides_entry_array_parameter(device float in[], device float *out [[buffer(1)]])
{
    {
        half in = 1.0h;
        static_assert(sizeof(in + in) == 2 && sizeof(-in) == 2, "the local");
        out[0] = in;
    }
}
