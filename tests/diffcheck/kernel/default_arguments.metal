// RUN: grid=16 local=8 cases=3
// A call that leaves out trailing arguments takes the defaults of the function it chooses: a default read from a
// later declaration, one that calls a function or names a constant, overloads that default differently, and a
// member function (static or not). Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
constant int kD = 9;
float f1(float a, float b = 2.0f) { return a * b; }
int g1(int a, int b = 1, int c = 2) { return a + b * 10 + c * 100; }
int g1(float a, int b = 5) { return int(a) + b; }
int f3(int a = kD + 1) { return a; }
int fK(int x = kD) { return x; }
int hK(int kD) { return fK() + kD; }
int f4(int a, int b = 3);
int f4(int a, int b) { return a - b; }
float f2(float a, float b = f1(1.0f, 4.0f)) { return a + b; }
struct S {
	int v;
	int m(int a, int b = 10) const { return v + a + b; }
	static int sm(int a = 4, int b = 1) { return a * 3 + b; }
};
kernel void k(device float* o [[buffer(0)]], device int* oi [[buffer(1)]], uint g [[thread_position_in_grid]]) {
	float x = float(g);
	S s;
	s.v = int(g);
	o[g * 4 + 0] = f1(x) + f1(x, 4.0f);
	o[g * 4 + 1] = f2(x) + f2(x, 1.0f);
	oi[g * 8 + 0] = g1(int(g)) + g1(int(g), 2) + g1(int(g), 2, 3);
	oi[g * 8 + 1] = g1(x) + g1(x, 7);
	oi[g * 8 + 2] = f3() + f3(int(g)) + f4(int(g)) + f4(int(g), 1);
	{
		int kD = 100;
		oi[g * 8 + 4] = fK() + kD + hK(int(g));
	}
	oi[g * 8 + 3] = s.m(1) + s.m(1, 2) + S::sm() + S::sm(2) + S::sm(2, 5);
}
