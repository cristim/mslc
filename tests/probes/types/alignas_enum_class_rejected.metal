// EXPECT: error alignas cannot be applied to an enumeration
//
// The scoped spelling. Apple: "'alignas' attribute cannot be applied to an enumeration".
enum class alignas(16) E { A };
kernel void alignas_enum_class_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
