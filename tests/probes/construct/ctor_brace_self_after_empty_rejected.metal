// EXPECT: error the braced list of the member "p"
// An empty nested list runs a constructor, whose value the next element would read: 8 in C++.
struct K { uint v; K() : v(7u) {} };
struct P { K k; uint b; };
struct S { P p; S() : p{{}, p.k.v + 1u} {} };
kernel void ctor_brace_self_after_empty_rejected(device uint *o [[buffer(0)]]) {
	S s;
	o[0] = s.p.b;
}
