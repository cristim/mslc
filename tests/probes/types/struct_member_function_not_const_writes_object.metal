// EXPECT: valid
// A non-const member function writes the object it is called on: "this" is a reference parameter, so the
// local's own storage changes. The two calls accumulate, which a by-value receiver would lose.
// DISASM-MATCH: OpFunctionParameter %_ptr_Function__struct_[0-9]+
// DISASM-CAPTURE: OpFunctionCall %void (%[0-9]+) (%[0-9]+) %float_1
// DISASM-MATCH-CAPTURED: OpFunctionCall %void $1 $2 %float_2
#include <metal_stdlib>
using namespace metal;
struct Acc { float sum; void add(float v) { sum += v; } float mean(uint c) const { return sum / float(c); } };
kernel void k(device float* out [[buffer(0)]])
{
	Acc a = {0.0f};
	a.add(1.0f);
	a.add(2.0f);
	out[0] = a.mean(3u);
}
