// EXPECT: error is a pointer, an array
// A by-value parameter deduces no pointer here.
template <typename T> struct H { uint a; H(T x) : a(1u) {} };
kernel void ctad_pointer_argument_rejected(device float *out [[buffer(0)]]) {
	H h(out); out[0] = h.a;
}
