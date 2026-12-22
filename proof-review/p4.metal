// EXPECT valid, o[0] = 7: a reference bound to *p inside the helper, given &s (master takes it for an array)
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; float bump() { a += 10.0f; return 1.0f; } };
void f(thread S* p) { thread S& r = *p; r.a = 7.0f; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ S s = { 1, 2 }; f(&s); o[0] = s.a; }
