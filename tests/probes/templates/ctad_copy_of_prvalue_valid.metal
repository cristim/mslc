// EXPECT: valid
// C++17 elides the copy of a temporary: the copy constructor runs once, for q, in each, and every object holds 2.
template <typename T = uint> struct P { T a; P() {} P(thread const P &o) : a(o.a + T(1)) {} };
kernel void ctad_copy_of_prvalue_valid(device uint *out [[buffer(0)]]) {
	P<uint> q; q.a = 1u;
	P p = P(q);
	P r = P<uint>(q);
	P s{P<uint>(q)};
	P t = q;
	out[0] = p.a + r.a * 10u + s.a * 100u + t.a * 1000u;
}
