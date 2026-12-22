// EXPECT: valid
// Refs #535. The parameters of an operator are counted with a shift inside parentheses in a template argument, and
// with ">>" closing two lists.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct Op { T v[N]; };
template <typename T> struct Box { T held; };
Op<int, (4 >> 1)> operator-(Op<int, (4 >> 1)> a, Op<int, (4 >> 1)> b) { a.v[0] -= b.v[0]; return a; }
Op<int, 2> operator/(Op<int, (4 >> 1)> a, int b) { a.v[0] /= b; return a; }
int operator%(Op<int, 1> a, Op<int, (4>>1)> b) { return 1; }
int operator%(Op<int, (4>>1)> b, Op<int, 1> a) { return 2; }
int operator+(Box<Box<int>> a, Box<Box<int>> b) { return a.held.held + b.held.held; }
kernel void k(device int* o [[buffer(0)]]) {
	Op<int, 2> a;
	Op<int, 2> b;
	Op<int, 1> c;
	Box<Box<int>> d;
	a.v[0] = o[1];
	b.v[0] = o[2];
	c.v[0] = 1;
	d.held.held = o[3];
	o[0] = (a - b).v[0] + (a / 3).v[0] + c % b + b % c + (d + d);
}
