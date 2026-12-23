// EXPECT: valid
// Refs cristim/mslc#548: [temp.arg.type]. array<T, N> is a type argument of a class template: written with and
// without metal::, N an expression or a parameter of an outer class template, nested, and deduced from an argument.
// Two instances that differ in N only are two types. Values: tests/diffcheck/kernel/class_template_gaps.metal.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct B { T v; T w; };
template <typename T, int N> struct W { B<array<T, N>> b; };
template <typename T> uint bytes(B<T> b) { return sizeof(T); }
static_assert(sizeof(B<array<uint, 2>>) == 16, "two");
static_assert(sizeof(B<metal::array<uint, 1 + 2>>) == 24, "three");
static_assert(sizeof(B<array<array<uint, 2>, 3>>) == 48, "nested");
static_assert(sizeof(W<uint, 4>) == 32, "parameter");
kernel void k(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]])
{
	B<array<uint, 2>> a = { { i, 1u }, { 2u, 3u } };
	B<array<uint, 3>> c = { { 4u, 5u, i }, { 6u, 7u, 8u } };
	B<array<array<uint, 2>, 3>> n = {};
	W<uint, 4> x = {};
	n.v[2][1] = i;
	x.b.w[3] = i;
	o[0] = a.v[0] + c.w[2] + n.v[2][1] + x.b.w[3] + bytes(a) + bytes(c) + bytes(n);
}
