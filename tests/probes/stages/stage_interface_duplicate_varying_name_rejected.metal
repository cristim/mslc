// EXPECT: error duplicated stage interface name "a"
#include <metal_stdlib>
using namespace metal;

struct VOut {
	float4 p [[position]];
	float4 a;
	float4 b [[user(a)]];
};

vertex VOut vs_main() {
	VOut o;
	o.p = float4(1.0);
	o.a = float4(0.0);
	o.b = float4(0.0);
	return o;
}
