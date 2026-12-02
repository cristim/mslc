// EXPECT: valid
// The branch of if constexpr that is not taken is not instantiated: Rec<T, 0> never names Rec<T, -1>, and sum<0>
// never calls sum<-1> (without this the recursion nests until the depth limit).
// DISASM-NOT: OpFunctionCall %float %_ptr
#include <metal_stdlib>
using namespace metal;
template<typename T, int N> struct Rec {
	static T run(T x) {
		if constexpr (N == 0) return x;
		else return Rec<T, N - 1>::run(x * T(2) + T(N));
	}
};
template<int N, typename T> T sum(T x) {
	if constexpr (N == 0) { return x; }
	else { return sum<N - 1>(x + T(N)); }
}
template<typename T> T pick(T x) {
	if constexpr (is_same_v<T, float>) { return x * 2.0f; }
	else if constexpr (is_integral_v<T>) { return x + T(100); }
	else { return x; }
}
kernel void k(device float* o [[buffer(0)]], device int* oi [[buffer(1)]], uint g [[thread_position_in_grid]])
{
	o[g] = Rec<float, 4>::run(float(g)) + sum<5>(float(g)) + pick(float(g));
	oi[g] = pick(int(g));
}
