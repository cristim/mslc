// EXPECT: error which has a constructor to run
// C++ gives 6; filling the members in order would give 3.
struct S { uint a; constexpr S(uint x) : a(x * 2u) {} };
constant S h = {3u};
kernel void ctor_constant_braced_rejected(device uint *o [[buffer(0)]]) {
	o[0] = h.a;
}
