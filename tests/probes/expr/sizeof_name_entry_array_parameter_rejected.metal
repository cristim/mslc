// EXPECT: error sizeof of this expression is not lowered
//
// Apple gives 8 for sizeof of an array parameter, which decays to a pointer. The entry point keeps its array
// parameter undecayed, so neither the parser nor lowering has its type and the size is refused, not given as the 4
// of one element.
kernel void sizeof_name_entry_array_parameter_rejected(device float in[], device float *out [[buffer(1)]])
{
    float a[sizeof(in)];
    a[0] = 1.0f;
    out[0] = a[0];
}
