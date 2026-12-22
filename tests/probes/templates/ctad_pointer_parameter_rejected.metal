// EXPECT: error has another form
// Deduction through a pointer parameter is not lowered.
template <typename T> struct V { T a; V(const device T *p) : a(p[0]) {} };
kernel void ctad_pointer_parameter_rejected(device float *out [[buffer(0)]]) {
	V v(out); out[0] = v.a;
}
