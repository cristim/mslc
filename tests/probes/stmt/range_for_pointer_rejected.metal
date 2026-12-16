// EXPECT: error the range of a range-based for has to be an array
//
// Apple: "invalid range expression of type 'device float *'; no viable 'begin' function available".
kernel void range_for_pointer_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    for (float a : out) { out[i] += a; }
}
