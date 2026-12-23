// EXPECT: error write the argument list, as in P<float>
// Apple keeps the packed type through an operator; mslc does not deduce from one, where it would give float3.
template <typename T> struct P { T a; P(T x) : a(x) {} };
kernel void ctad_packed_operator_rejected(device uint *out [[buffer(0)]]) {
	packed_float3 v = packed_float3(1.0f, 2.0f, 3.0f); P p(v * 2.0f); out[0] = uint(sizeof(p));
}
