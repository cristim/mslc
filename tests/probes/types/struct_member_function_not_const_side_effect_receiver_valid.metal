// EXPECT: valid
// DISASM-CAPTURE: %([0-9]+) = OpFunctionCall %int 
// DISASM-MATCH-CAPTURED: OpAccessChain %_ptr_Function__struct_[0-9]+ %[0-9]+ %$1
// DISASM-NO-MATCH: OpFunctionCall %int .*OpFunctionCall %int 
// The lowering names the receiver twice, to copy it in and out, but its index runs once: out[0] = 2.
struct Acc { float sum; void add(float v) { sum += v; } };
int next(thread int& i) { i += 1; return i - 1; }
kernel void k(device float* out [[buffer(0)]])
{
	Acc a[2] = {{0.0f}, {0.0f}};
	int i = 0;
	a[next(i)].add(1.0f);
	out[0] = a[0].sum + float(i);
}
