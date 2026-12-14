// EXPECT: error alignas cannot be applied to an enumeration
//
// Apple: "'alignas' attribute cannot be applied to an enumeration".
enum alignas(16) E { A };
kernel void alignas_enum_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = float(A);
}
