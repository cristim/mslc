// EXPECT: valid
// Each instance of a class template has its own static members, an explicit specialisation its own values, and a
// function template reads them through its type parameter.
// DISASM-MATCH: OpTypeArray %float %uint_7(_[0-9]+)?
// DISASM-MATCH: OpTypeArray %float %uint_11(_[0-9]+)?
// DISASM-MATCH: OpStore %[0-9]+ %int_23(_[0-9]+)? Aligned
// DISASM-MATCH: OpReturnValue %int_7(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct Kernel {
	static constant constexpr int size = 2 * N + 1;
	static constexpr constant int table[2] = { N, size };
	T w[size];
	int length() const { return size + table[0] - N; }
};
template <> struct Kernel<int, 3> { static constexpr constant int size = 23; int w[2]; };
static_assert(Kernel<float, 3>::size == 7, "primary");
static_assert(Kernel<int, 3>::size == 23, "specialisation");
// The instance is made above this template, as "K::size" needs.
template <typename K> int sizeOfKernel() { return K::size; }
kernel void m(device int* o [[buffer(0)]], device float* f [[buffer(1)]]) {
	Kernel<float, 3> a;
	Kernel<float, 5> b;
	a.w[0] = f[0];
	b.w[0] = f[1];
	o[0] = a.length() + b.length();
	o[1] = Kernel<int, 3>::size;
	o[2] = sizeOfKernel<Kernel<float, 3>>() + a.size + Kernel<float, 5>::table[o[3]];
	f[2] = a.w[0] + b.w[0];
}
