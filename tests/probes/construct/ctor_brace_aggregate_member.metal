// EXPECT: valid
// DISASM: OpCompositeConstruct
// C++17 [dcl.init.aggr]: nested braces fill nested members; clang++ gives 10.
struct P { uint x; uint y; };
struct N { P p; uint z; };
struct S { N n; S(uint x) : n{{x, 3u}, 4u} {} };
kernel void ctor_brace_aggregate_member(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.n.p.x + s.n.p.y + s.n.z;
}
