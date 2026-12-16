// EXPECT: error a range-based for whose variable has the name of its range ("a") is not lowered
//
// Apple accepts it: the range is read before the variable is declared. mslc reads the header as "T a = range", in
// which the name is already the variable, so it is refused, not miscompiled.
kernel void range_for_variable_named_as_range_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[3] = { 1, 2, 3 };
    for (float a : a) { out[i] += a; }
}
