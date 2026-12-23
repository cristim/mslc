// EXPECT: error excess elements in P initializer
// C++17 [dcl.init.aggr]/7: more elements than members.
struct P { uint x; };
struct S { P p; S(uint x) : p{x, x} {} };
kernel void ctor_brace_aggregate_excess_rejected(device uint *o [[buffer(0)]]) {
	S s(3u);
	o[0] = s.p.x;
}
