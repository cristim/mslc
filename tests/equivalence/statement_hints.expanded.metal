// statement_hints.macro.metal without its hints.
#include <metal_stdlib>
using namespace metal;

kernel void k(device uint *o [[buffer(0)]], constant uint &c [[buffer(1)]]) {
	uint s = 0;
	for (uint i = 0; i < 4; ++i) {
		s += i;
	}
	for (uint i = 0; i < 4; ++i)
		s += i;
	while (s < 20) {
		++s;
	}
	do {
		--s;
	} while (s > 12);
	if (c == 0) {
		s += 1;
	} else {
		s += 2;
	}
	switch (c) {
	case 0: s += 1; break;
	default: break;
	}
	if (c > 1) s += 3;
	o[0] = s;
}
