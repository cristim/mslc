// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %void
//
// A reference capture of a built-in parameter names a variable: read, written in the lambda and read after it,
// through a nested lambda, a vector and its component.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]],
	uint3 t [[thread_position_in_threadgroup]], uint3 n [[threads_per_threadgroup]])
{
	auto read = [&] { out[g] = n.x; };
	read();
	auto step = [&] { [&] { g += 1u; }(); };
	step();
	auto move = [&t] { t.x += 2u; };
	move();
	out[g] = g + t.x;
}
