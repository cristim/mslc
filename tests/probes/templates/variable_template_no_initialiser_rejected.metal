// EXPECT: error needs an initialiser
// A declaration without a definition is refused.
template <typename T> constant T later;
kernel void variable_template_no_initialiser_rejected(device float *out [[buffer(0)]]) {
	out[0] = 0.0f;
}
