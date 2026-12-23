// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %void
//
// A reference capture of a built-in parameter names a variable: read, written in the lambda and read after it,
// through a nested lambda, a vector by component and a scalar.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint3 g [[thread_position_in_grid]],
	uint3 t [[thread_position_in_threadgroup]], uint3 n [[threads_per_threadgroup]],
	uint i [[thread_index_in_threadgroup]])
{
	auto read = [&] { out[g.x] = n.x; };
	read();
	auto step = [&] { [&] { g.x += 1u; }(); };
	step();
	auto move = [&t] { t.x += 2u; };
	move();
	auto next = [&] { i += 1u; };
	next();
	out[g.x] = g.x + t.x + i;
}
