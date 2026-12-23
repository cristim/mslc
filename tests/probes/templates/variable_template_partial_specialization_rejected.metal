// EXPECT: error a specialization of a variable template is not lowered
// A partial specialization is refused.
template <typename T, typename U> constant constexpr int pick = 1;
template <typename T> constant constexpr int pick<T, int> = 2;
kernel void variable_template_partial_specialization_rejected(device float *out [[buffer(0)]]) {
	out[0] = pick<float, int>;
}
