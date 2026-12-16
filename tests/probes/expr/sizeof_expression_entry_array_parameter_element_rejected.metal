// EXPECT: error sizeof of this expression is not lowered
//
// An element of an entry point's "float4 in[]" is a float4, 16 bytes in Apple. mslc binds the parameter as its
// element, so in[0] would be read as one component (4); the size is refused for the name and for anything reached
// from it. Apple accepts this.
kernel void sizeof_expression_entry_array_parameter_element_rejected(device float4 in[], device float *out [[buffer(1)]])
{
    float a[sizeof(in[0])];
    a[0] = 1.0f;
    out[0] = a[0];
}
