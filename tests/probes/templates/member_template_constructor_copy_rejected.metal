// EXPECT: error copy construction of "S" with parentheses when it declares a constructor template is not lowered yet
// A constructor template taking U& beats the implicit copy constructor for S s2(s1); that is not lowered.
#include <metal_stdlib>
using namespace metal;
struct S {
	float a;
	template <typename U> S(thread U &x) : a(1.0f) {}
};
kernel void k(device float* out [[buffer(0)]])
{
	int v = 2;
	S s1(v);
	S s2(s1);
	out[0] = s2.a;
}
