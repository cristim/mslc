// RUN: grid=8 local=8 cases=3
// An assignment evaluates its right operand before its left one, so a step on either side changes which element
// is stored to: a[i] = i++, a[i++] = i, a[i] += i++, s.v[s.n] = s.n++, f[i] = int(i++) and a[i] = bump(i) through
// a reference. Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
struct S { int v[4]; int n; };
int bump(thread int& x) { x += 2; return x; }
kernel void k(device int* oi [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	int a[4] = { 0, 0, 0, 0 };
	int i = 1;
	a[i] = i++;
	oi[g * 8 + 0] = a[0] * 1000 + a[1] * 100 + a[2] * 10 + a[3] + i * 10000;
	int b[4] = { 5, 6, 7, 8 };
	i = 0;
	b[i++] = i;
	oi[g * 8 + 1] = b[0] * 1000 + b[1] * 100 + b[2] * 10 + b[3] + i * 10000;
	int c[4] = { 1, 2, 3, 4 };
	i = 1;
	c[i] += i++;
	oi[g * 8 + 2] = c[0] * 1000 + c[1] * 100 + c[2] * 10 + c[3] + i * 10000;
	S s;
	s.v[0] = 0; s.v[1] = 0; s.v[2] = 0; s.v[3] = 0;
	s.n = 1;
	s.v[s.n] = s.n++;
	oi[g * 8 + 3] = s.v[0] * 1000 + s.v[1] * 100 + s.v[2] * 10 + s.v[3] + s.n * 10000;
	int f[4] = { 3, 3, 3, 3 };
	i = int(g % 3);
	f[i] = int(i++);
	oi[g * 8 + 4] = f[0] * 1000 + f[1] * 100 + f[2] * 10 + f[3];
	oi[g * 8 + 5] = i;
	int d[4] = { 0, 0, 0, 0 };
	i = 1;
	d[i] = bump(i);
	oi[g * 8 + 6] = d[0] * 1000 + d[1] * 100 + d[2] * 10 + d[3] + i * 10000;
	int e[4] = { 9, 9, 9, 9 };
	i = 1;
	e[i] = e[i++] + 1;
	oi[g * 8 + 7] = e[0] * 1000 + e[1] * 100 + e[2] * 10 + e[3] + i * 10000;
}
