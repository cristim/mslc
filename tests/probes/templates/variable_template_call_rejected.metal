// EXPECT: error a function call in the initialiser
// A call would be resolved among the overloads of the use, not of the definition.
constexpr float half_of(float x) { return x * 0.5f; }
template <typename T> constant constexpr T h = half_of(T(1));
kernel void variable_template_call_rejected(device float *out [[buffer(0)]]) {
	out[0] = h<float>;
}
