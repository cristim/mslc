// EXPECT: valid
// DISASM: OpFunctionCall
//
// An explicit specialization with alignas, declared after the primary template, is not "declared after an
// instance of it was made": the seed match skips the alignas tokens to see the name. Apple accepts it.
template <int N> struct Pow {
	template <typename T> static T eval(T x) { return x * Pow<N - 1>::eval(x); }
};
template <> struct alignas(16) Pow<0> {
	template <typename T> static T eval(T) { return T(1); }
};
template <int N> float viaPow(float x) { return Pow<N>::eval(x); }
static_assert(alignof(Pow<0>) == 16, "alignas on the specialization");
kernel void alignas_specialization_after_seed(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	out[i] = viaPow<3>(2.0f);
}
