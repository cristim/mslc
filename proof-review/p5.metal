// EXPECT error (or valid with o[0] = 12, never 2): s.bump() writes s while &s.a is a copy
#include <metal_stdlib>
using namespace metal;
struct S { float a; float b; float bump() { a += 10.0f; return 1.0f; } };
void f(float v, thread float* p) { *p += v; }
kernel void k(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]])
{ S s = { 1, 2 }; f(s.bump(), &s.a); o[0] = s.a; }
