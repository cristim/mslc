// EXPECT: error the braced list of "p" reads it
// A designator zeroes p.a before p.b reads it.
struct P { uint a; uint b; };
kernel void self_list_designator_rejected(device uint *o [[buffer(0)]]) {
	uint x = o[0];
	P p = { .b = p.a }; o[1] = p.b;
}
