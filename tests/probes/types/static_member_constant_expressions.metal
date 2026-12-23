// EXPECT: valid
// A static member is a constant expression: array lengths, template arguments, static_assert, case labels, other
// constants' initialisers and attribute indices.
// DISASM-MATCH: OpTypeArray %float %uint_6(_[0-9]+)?
// DISASM-MATCH: OpSwitch %[0-9]+ %[0-9]+ 6
// DISASM-MATCH: OpStore %[0-9]+ %int_13(_[0-9]+)? Aligned
// REFLECT: "kind": "Buffer", "metal_index": 6
#include <metal_stdlib>
using namespace metal;
struct S {
	static constexpr constant int n = 6;
	static constexpr constant int table[3] = { 2, 4, 6 };
};
constant int derived = S::n * 2 + 1;
static_assert(S::n == 6, "n");
static_assert(S::table[1] == 4, "table");
template <int N> int templated() { float a[N]; a[0] = 1.0f; return N + int(a[0]); }
kernel void m(device int* o [[buffer(S::n)]]) {
	static_assert(derived == 13, "derived");
	float a[S::table[2]];
	a[o[0]] = 2.0f;
	o[1] = templated<S::n>() + int(a[0]);
	o[2] = derived;
	switch (o[3]) {
	case S::n: o[4] = 1; break;
	}
}
