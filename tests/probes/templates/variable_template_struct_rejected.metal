// EXPECT: error scalar or vector type
// A variable template of a struct type is refused.
struct P { float a; };
template <typename T> constant constexpr P origin = { T(1) };
kernel void variable_template_struct_rejected(device float *out [[buffer(0)]]) {
	out[0] = origin<float>.a;
}
