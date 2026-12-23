// EXPECT: error aggregate is C++20
// An aggregate class template has no deduction in C++17.
template <typename T> struct B { T a; T b; };
kernel void ctad_aggregate_rejected(device float *out [[buffer(0)]]) {
	B b{1u, 2u}; out[0] = b.a;
}
