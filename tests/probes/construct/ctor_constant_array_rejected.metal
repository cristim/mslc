// EXPECT: error which has a constructor to run
// C++ gives 5; an element left out of the list would be zero.
struct A { uint x; constexpr A() : x(5u) {} };
struct B { A a; uint n; };
constant B h[2] = {};
kernel void ctor_constant_array_rejected(device uint *o [[buffer(0)]]) {
	o[0] = h[1].a.x;
}
