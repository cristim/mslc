// EXPECT: valid
// MSL 4.4: a reference bound to *p inside the helper, given &s and a pointer into an array.
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; };
void f(thread S* p) { thread S& r = *p; r.a = 7.0f; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	S s = { 1, 2 };
	f(&s);
	S all[2] = { { 1, 2 }, { 3, 4 } };
	f(all + 1);
	o[0] = s.a + all[1].a;
}
