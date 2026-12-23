// EXPECT: error that is an array
// A variable template of an array type is refused.
template <typename T> constant constexpr T table[2] = { T(1), T(2) };
kernel void variable_template_array_rejected(device float *out [[buffer(0)]]) {
	out[0] = table<float>[1];
}
