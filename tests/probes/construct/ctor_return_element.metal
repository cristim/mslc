// EXPECT: valid
// DISASM: OpConstant %uint 500
// Returning an element copies it; clang++ -std=c++17 gives 501.
struct Q { uint a; Q() {} Q(thread const Q &o) : a(o.a + 500u) {} };
Q second(uint v) { Q all[2]; all[1].a = v; return all[1]; }
kernel void ctor_return_element(device uint *o [[buffer(0)]]) {
	o[0] = second(1u).a;
}
