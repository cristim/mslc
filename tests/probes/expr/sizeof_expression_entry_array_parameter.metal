// EXPECT: valid
//
// An entry point's "float in[]" decays to a pointer (C++17 [dcl.fct]/5), 8 bytes.
kernel void sizeof_expression_entry_array_parameter(device float in[], device float *out [[buffer(1)]])
{
    static_assert(sizeof(in) == 8 && alignof(in) == 8, "a pointer");
    out[0] = in[0];
}
