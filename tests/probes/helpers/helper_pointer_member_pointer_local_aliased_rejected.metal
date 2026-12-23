// EXPECT: error passes an element or member through
// MSL 4.4: a pointer local to s reaches the storage of the copied &s.a.
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; };
void f(thread float* p, thread S* s) { *p = 1.0f; s->a = 2.0f; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	S s = { 0, 0 };
	thread S* q = &s;
	f(&s.a, q);
	o[0] = s.a;
}
