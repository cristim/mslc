// EXPECT: valid
// SPIR-V 2.18.2: the const reference is passed by pointer (#574), so w(c, c) gives both parameters one variable and
// both are decorated Aliased.
// DISASM-MATCH: OpDecorate %[A-Za-z0-9_]+ Aliased[^%]+OpDecorate %[A-Za-z0-9_]+ Aliased
#include <metal_stdlib>
using namespace metal;
struct C { float n; };
float w(const thread C& a, thread C& b) { b.n += 1.0f; return a.n; }
kernel void k(device float* o [[buffer(0)]])
{
	C c = { 1.0f };
	o[0] = w(c, c);
}
