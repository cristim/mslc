// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
// DISASM-MATCH: OpTypeStruct %int
// DISASM-MATCH: OpFunctionParameter %_ptr_Function_half
// DISASM-NOT: OpTypeStruct %half
//
// A lambda inside a lambda captures through the one around it, by copy and by reference.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	float a = float(i);
	int c = int(i);
	half sum = 0.0h;
	auto outer = [&] {
		auto inner = [&] { sum += half(a); };
		inner();
		return [=] { return a * 2.0f; }();
	};
	auto copied = [c] { return [c] { return [&c] { return c; }(); }(); };
	auto local = [n = a]() mutable { [&] { n += 1.0f; }(); return n; };
	a += 1.0f;
	c = 100;
	out[i] = outer() + float(copied()) + local() + float(sum);
}
