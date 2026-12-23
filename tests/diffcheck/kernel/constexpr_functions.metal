// The same constexpr functions evaluated by the compiler (program-scope constants) and called at run time with the
// same arguments read from a buffer: each pair of outputs has to agree.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=16 seed=11 cases=2 elems=256

constexpr int loops(int n) {
	int s = 0;
	for (int i = 0; i < n; ++i) {
		if (i == 3) continue;
		if (i == 8) break;
		s += i;
	}
	do { s *= 3; } while (s < 1000);
	return s;
}
constexpr uint mixBits(uint v) {
	uint h = v;
	for (int i = 0; i < 5; ++i) {
		h ^= h << 13;
		h *= 2654435761u;
		h >>= 1;
	}
	return h - 7u;
}
constexpr int narrow(int v) {
	char c = v;
	short s = v * 300;
	uchar u = v;
	return c * 1000000 + s + u;
}
constexpr int pick(int v) {
	switch (v & 3) {
		case 0: return v / -3;
		case 1: return v % -7;
		case 2: return -v >> 2;
		default: break;
	}
	return ~v;
}
constexpr long wide(int v) {
	long big = v;
	big *= 100003;
	return big * big;
}

constexpr float halved(bool c) { return (c ? 1 : 2.5f) / 2; }
enum Level { Low = 2, High = 9 };
constexpr int rankOf(Level l) { return l == High ? 20 : 10; }
constexpr int rankOf(int v) { return v; }
constexpr int shadowed(int v) {
	int x = v;
	{
		int y = x + 1;
		x = y * y;
	}
	return x;
}
constexpr int mixed(int v, uint u) { return int((v < 0 ? v : u) % 1000u) + int(v / 2.0f); }

constant int A = loops(10);
constant uint B = mixBits(123456789u);
constant int C = narrow(200);
constant int E = pick(-41) + 1000 * pick(-42) + 1000000 * pick(-43);
constant long F = wide(77);
constant float G = halved(true);
constant int H = rankOf(High) + rankOf(3);
constant int I = shadowed(12);
constant int J = mixed(-5, 7u);

kernel void constexpr_functions(device const int *in [[buffer(0)]], device int *out [[buffer(1)]],
	uint i [[thread_position_in_grid]])
{
	const int zero = in[i] & 0;
	device int *o = out + i * 16;
	o[0] = A;
	o[1] = loops(10 + zero);
	o[2] = int(B);
	o[3] = int(mixBits(123456789u + uint(zero)));
	o[4] = C;
	o[5] = narrow(200 + zero);
	o[6] = E;
	o[7] = pick(-41 + zero) + 1000 * pick(-42 + zero) + 1000000 * pick(-43 + zero);
	o[8] = int(F);
	o[9] = int(wide(77 + zero));
	o[10] = int(F >> 32);
	o[11] = int(wide(77 + zero) >> 32);
	o[12] = int(G * 64.0f) - int(halved(zero == 0) * 64.0f);
	o[13] = H - rankOf(zero == 0 ? High : Low) - rankOf(3 + zero);
	o[14] = I - shadowed(12 + zero);
	o[15] = J - mixed(-5 + zero, 7u);
}
