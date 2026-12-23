// EXPECT: valid
// Inside the struct a static member is named bare: in later members, in constructors and in member functions, where
// it hides the file-scope "k" and a parameter of the same name hides it.
// DISASM-MATCH: OpTypeArray %float %uint_7(_[0-9]+)?
// DISASM-NO-MATCH: OpTypeArray %float %uint_99(_[0-9]+)?
// DISASM-MATCH: OpReturnValue %int_7(_[0-9]+)?
// DISASM-MATCH: OpReturnValue %int_14(_[0-9]+)?
// DISASM-NO-MATCH: OpReturnValue %int_99(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
constant int k = 99;
struct S {
	int made;
	S() { made = k; }
	int bare() const { return k; }
	int twice() const { return twiceK; }
	int shadowed(int k) const { return k; }
	static constexpr constant int k = 7, twiceK = k * 2;
	float v[k];
};
kernel void m(device int* o [[buffer(0)]], device float* f [[buffer(1)]]) {
	S s = S();
	s.v[0] = f[0];
	o[0] = s.made + s.bare() + s.twice() + s.shadowed(o[1]);
	f[1] = s.v[0];
}
