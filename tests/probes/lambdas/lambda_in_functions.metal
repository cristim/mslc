// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float
// DISASM-MATCH: OpSwitch
//
// Lambdas in a helper, in a member function, in a loop, around a switch and in another lambda; one calls a
// helper declared above, and an array of their results is indexed as ever.
#include <metal_stdlib>
using namespace metal;
float half_of(float x) { return x * 0.5f; }
struct S {
	float v;
	float run() const { auto twice = [](float x) { return x * 2.0f; }; return twice(v); }
};
float helper(float x) { return [](float y) { return half_of(y); }(x); }
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	S s;
	s.v = float(i);
	float results[2] = { [](float x) { return [](float y) { return y + 1.0f; }(x) * 3.0f; }(s.run()), helper(8.0f) };
	for (int n = 0; n < 2; ++n) {
		auto pick = [](int m) {
			switch (m) {
			case 0: return 5.0f;
			default: break;
			}
			return 7.0f;
		};
		results[n] += pick(n);
	}
	out[i] = results[0] + results[([](int x) { return x; })(1)];
}
