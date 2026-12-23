// EXPECT: error only a constant can be declared at file scope
// A file-scope variable template is in the constant address space.
template <typename T> constexpr T two = T(2);
kernel void variable_template_not_constant_rejected(device float *out [[buffer(0)]]) {
	out[0] = two<float>;
}
