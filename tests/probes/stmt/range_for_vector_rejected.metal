// EXPECT: error the range of a range-based for has to be an array
//
// Apple: "invalid range expression of type 'float3' (vector of 3 'float' values); no viable 'begin' function
// available".
kernel void range_for_vector_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float3 v = float3(1);
    for (float a : v) { out[i] += a; }
}
