// The branch and unroll hints change no result: the module of statement_hints.expanded.metal, which has none.
// Apple (Metal 4.0) takes them (cristim/mslc#547).
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]], constant uint &c [[buffer(1)]]) {
	uint s = 0;
	[[unroll]] for (uint i = 0; i < 4; ++i) {
		s += i;
	}
	[[unroll(4)]] for (uint i = 0; i < 4; ++i)
		s += i;
	[[clang::loop_unroll(full)]] while (s < 20) {
		++s;
	}
	[[unroll]] do {
		--s;
	} while (s > 12);
	if (c == 0) [[likely]] {
		s += 1;
	} else [[unlikely]] {
		s += 2;
	}
	switch (c) {
	case 0: [[likely]] s += 1; break;
	default: [[unlikely]] break;
	}
	[[likely]] if (c > 1) s += 3;
	o[0] = s;
}
