// EXPECT: valid
// A static member initialised by a constexpr call, read through a template parameter (#532, #533).
// DISASM-MATCH: OpIMul %int %int_17 %int_2
#include <metal_stdlib>
using namespace metal;
constexpr int sq(int x) { return x * x; }
struct S { static constexpr constant int k = sq(4) + 1; };
template <typename T> int twice() { return T::k * 2; }
kernel void m(device int* o [[buffer(0)]]) {
	static_assert(S::k == 17, "k");
	int a[sq(S::k) - 286];
	static_assert(sizeof(a) == 12, "length");
	o[0] = twice<S>();
}
