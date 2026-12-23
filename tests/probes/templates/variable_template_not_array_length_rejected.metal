// EXPECT: error constant
// A float instance is no array length, as an ordinary float constant is none.
template <typename T> constant constexpr T two = T(2);
kernel void variable_template_not_array_length_rejected(device float *out [[buffer(0)]]) {
	float a[two<float>]; a[0] = 1.0f; out[0] = a[0];
}
