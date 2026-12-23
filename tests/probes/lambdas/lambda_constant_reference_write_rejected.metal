// EXPECT: error cannot store through "p"
#include <metal_stdlib>
using namespace metal;
struct P { float x; };
kernel void k(device float* out [[buffer(0)]], constant P& p [[buffer(1)]])
{
	auto f = [&p]() mutable { p.x = 1.0f; return p.x; };
	out[0] = f();
}
