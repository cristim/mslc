// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
//
// A lambda inside a lambda captures through the one around it, by copy and by reference.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	float a = float(i);
	float sum = 0.0f;
	auto outer = [&] {
		auto inner = [&] { sum += a; };
		inner();
		return [=] { return a * 2.0f; }();
	};
	auto copied = [a] { return [a] { return [&a] { return a; }(); }(); };
	auto local = [n = a]() mutable { [&] { n += 1.0f; }(); return n; };
	a += 1.0f;
	out[i] = outer() + copied() + local() + sum;
}
