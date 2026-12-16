// EXPECT: valid
// DISASM-MATCH: OpConstantNull %_struct_[0-9]+
// S() and S{} of a struct whose default constructor is "= default" are value-initialised: every member is zero
// ([dcl.init]/8). Apple gives 7 for o[i] here.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=1
// DIFFCHECK-EXCLUDE: a the kernel only writes it
struct S { float x; int n; S() = default; explicit S(float v) { x = v; n = 1; } };
inline S make() { return S(); }
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	S s = S();
	S t{};
	S u = {};
	o[i] = s.x + t.x + u.x + float(s.n + t.n + u.n) + S().x + make().x + S(7.0f).x;
}
