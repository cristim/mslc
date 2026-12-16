// EXPECT: error goes before its __attribute__
//
// Apple: "expected ';' at end of declaration". The attribute follows the array length; only alignas may precede it.
kernel void alignas_gnu_variable_before_array_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x __attribute__((aligned(16))) [3];
    out[i] = 1;
}
