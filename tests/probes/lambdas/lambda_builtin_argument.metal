// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %void
//
// A built-in parameter passed to the mutable reference parameter of a lambda or another object's operator().
#include <metal_stdlib>
using namespace metal;
struct F { void operator()(thread uint& x) const { x += 1u; } };
kernel void k(device uint* out [[buffer(0)]], uint g [[thread_position_in_grid]], uint s [[thread_index_in_threadgroup]])
{
	auto add = [](thread uint& x) { x += 1u; };
	add(g);
	F f;
	f(s);
	out[g] = g + s;
}
