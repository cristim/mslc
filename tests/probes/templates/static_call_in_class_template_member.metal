// EXPECT: valid
// Refs #555. A member of a class template calls "Op::apply" through the class's parameter, and through a using of it,
// for a struct declared below the class template.
// DISASM: OpConstant %int 121
#include <metal_stdlib>
using namespace metal;
template <typename Op> struct Reducer {
	static int run(int a, int b) { return Op::apply(a, b); }
	int twice(int a) const { using O = Op; return O::apply(a, a); }
};
struct Add { static int apply(int a, int b) { return a + b + 121; } };
kernel void m(device int* o [[buffer(0)]]) {
	Reducer<Add> r;
	o[0] = Reducer<Add>::run(o[1], o[2]) + r.twice(o[3]);
}
