// EXPECT: error has no default
// Too few arguments.
template <typename T, int N> constant constexpr T scaled = T(N);
kernel void variable_template_missing_argument_rejected(device float *out [[buffer(0)]]) {
	out[0] = scaled<float>;
}
