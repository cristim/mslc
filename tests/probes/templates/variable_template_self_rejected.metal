// EXPECT: error nests deeper than 64 levels
// An initialiser that names its own template has no end.
template <int N> constant constexpr int down = down<N - 1> + 1;
kernel void variable_template_self_rejected(device float *out [[buffer(0)]]) {
	out[0] = down<3>;
}
