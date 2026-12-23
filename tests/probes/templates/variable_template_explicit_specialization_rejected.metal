// EXPECT: error a specialization of a variable template is not lowered
// An explicit specialization is refused rather than read as the primary template.
template <typename T> constant constexpr T two = T(2);
template <> constant constexpr float two<float> = 3.0f;
kernel void variable_template_explicit_specialization_rejected(device float *out [[buffer(0)]]) {
	out[0] = two<float>;
}
