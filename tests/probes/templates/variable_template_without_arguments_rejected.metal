// EXPECT: error needs template arguments
// A variable template named without arguments is an error, even when every parameter has a default.
template <int N = 4> constant constexpr int dflt = N;
kernel void variable_template_without_arguments_rejected(device float *out [[buffer(0)]]) {
	out[0] = dflt;
}
