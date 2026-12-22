// EXPECT: valid
// MSL 4.4: &s.m is passed as a copy, taken after the other arguments, so their writes to s are
// in it (o[0] = 12 and o[1] = 3, never 2). The copy-out follows the call.
// The copy-in load follows the call of bump.
// DISASM-MATCH: OpFunctionCall %float %[A-Za-z0-9_]+ %[A-Za-z0-9_]+[^%]+%[A-Za-z0-9_]+ = OpAccessChain %_ptr_Function_float %[A-Za-z0-9_]+ %uint_0[_0-9]*[^%]+%[A-Za-z0-9_]+ = OpLoad %float
// DISASM-CAPTURE: OpFunctionCall %void %[A-Za-z0-9_]+ %[A-Za-z0-9_]+ (%[A-Za-z0-9_]+)
// DISASM-MATCH-CAPTURED: = OpLoad %float $1
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; float bump() { a += 10.0f; return 1.0f; } };
void first(float v, thread float* p) { *p += v; }
void second(thread float* p, float v) { *p += v; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	S s = { 1, 2 };
	first(s.bump(), &s.a);
	o[0] = s.a;
	S t = { 1, 2 };
	second(&t.a, t.a++);
	o[1] = t.a;
}
