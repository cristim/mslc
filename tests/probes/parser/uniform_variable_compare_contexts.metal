// EXPECT: valid
// A variable named uniform compares and shifts: after a comma, after "<", and as "uniform < a > b".
#include <metal_stdlib>
using namespace metal;
int pick(int a, int b) { return a + b; }
kernel void uniform_variable_compare_contexts(device int* out [[buffer(0)]], constant int& n [[buffer(1)]],
	constant int& a [[buffer(2)]], constant int& b [[buffer(3)]], uint i [[thread_position_in_grid]])
{
	int uniform = int(i);
	int x = pick(2, uniform < n >> 1);
	int y = 1 < uniform < n >> 1;
	int2 v = int2(1, uniform < n >> 1);
	int c = uniform<a>b ? 1 : 2;
	out[i] = x + y + v.y + c + (uniform < a > b);
}
