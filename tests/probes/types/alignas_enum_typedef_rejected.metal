// EXPECT: error alignas cannot be applied to an enumeration
//
// The typedef spelling. Apple: "'alignas' attribute cannot be applied to an enumeration".
typedef enum alignas(16) E { A } E_t;
kernel void alignas_enum_typedef_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = float(A);
}
