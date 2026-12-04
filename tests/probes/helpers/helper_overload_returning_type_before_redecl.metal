// EXPECT: valid
// Overload return-type checking filters out overloads whose default argument was added below the call.
#include <metal_stdlib>
using namespace metal;
struct A { int x; };
struct B { int y; };
A f(int a) { return A{a + 100}; }
B f(float a, float b) { return B{int(a + b)}; }
int caller(float x) { return f(x).x; }
B f(float a, float b = 2.0f);
kernel void k(device int* r [[buffer(0)]], uint idx [[thread_position_in_grid]]) {
	r[idx] = caller(float(idx) + 0.5f);
}
