// EXPECT: error the braced list of the member "p"
// A designator leaves the member before it to its constructor, whose value the element would read: 7 in C++.
struct K { uint v; K() : v(7u) {} };
struct P { K k; uint b; };
struct S { P p; S() : p{.b = p.k.v} {} };
kernel void ctor_brace_self_designated_rejected(device uint *o [[buffer(0)]]) {
	S s;
	o[0] = s.p.b;
}
