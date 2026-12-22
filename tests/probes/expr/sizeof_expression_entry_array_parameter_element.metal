// EXPECT: valid
//
// An element of an entry point's "float4 in[]" is a float4, 16 bytes: the parameter is a pointer to float4.
kernel void sizeof_expression_entry_array_parameter_element(device float4 in[], device float *out [[buffer(1)]])
{
    static_assert(sizeof(in[0]) == 16 && sizeof(*in) == 16, "the element");
    out[0] = in[0].x;
}
