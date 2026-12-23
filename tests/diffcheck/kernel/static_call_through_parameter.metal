// RUN: grid=8 local=8 cases=3
// Static member functions, a static data member and an enumerator reached through a template parameter: reduce<Add>,
// reduce<Mul> and reduce<Min> over a buffer, one template calling another. Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
template <typename Op> uint combine(uint a, uint b) { return Op::apply(a, b); }
template <typename Op> uint reduce(device const uint* p) {
	uint held[Op::width];
	for (int i = 0; i < Op::width; ++i) {
		held[i] = p[i];
	}
	uint result = Op::identity;
	for (int i = 0; i < Op::width; ++i) {
		result = combine<Op>(result, held[i]);
	}
	return result;
}
struct Add {
	enum { width = 8 };
	static constexpr constant uint identity = 0u;
	static uint apply(uint a, uint b) { return a + b; }
};
struct Mul {
	enum { width = 4 };
	static constexpr constant uint identity = 1u;
	static uint apply(uint a, uint b) { return a * b; }
};
struct Min {
	enum { width = 8 };
	static constexpr constant uint identity = 4294967295u;
	static uint apply(uint a, uint b) { return min(a, b); }
};
kernel void m(device uint* o [[buffer(0)]], device const uint* in [[buffer(1)]], uint g [[thread_position_in_grid]]) {
	o[g * 3 + 0] = reduce<Add>(in + g);
	o[g * 3 + 1] = reduce<Mul>(in + g);
	o[g * 3 + 2] = reduce<Min>(in + g);
}
