// EXPECT: valid
// Refs #535. MSL 1.5 (C++17 [temp.names]/3): ">>" closes two template argument lists, also after a number: in the
// explicit arguments of a call, in a type, in a specialisation, in an explicit instantiation and in a deduced
// parameter; ">>>" closes three. A ">>" inside parentheses is a shift.
// DISASM-MATCH: OpTypeArray %float %uint_2(_[0-9]+)?
// DISASM-MATCH: OpTypeArray %[0-9a-z_]+ %uint_3(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct Op { T v[N]; };
template <typename T> struct Box { T held; };
template <typename O> int size() { return 4; }
template <int N> int number() { return N; }
template <> int size<Op<int, 5>>() { return 1; }
template int size<Op<uint, 6>>();
template <typename T> int sum(Box<Op<T, 2>> a, T b) { return int(a.held.v[0] + b); }
kernel void k(device int* o [[buffer(0)]]) {
	Box<Box<Op<float, 2>>> three;
	array<array<float, 2>, 3> nested;
	Box<Op<float, (16 >> 2)>> shifted;
	shifted.held.v[0] = 4.0f;
	three.held.held.v[0] = 1.0f;
	nested[o[2]][0] = 3.0f;
	Box<Op<int, 2>> four;
	four.held.v[0] = o[3];
	o[1] = sum<int>(four, 1);
	o[0] = size<Op<float, 2>>() + size<Op<int, 5>>() + size<Box<Op<float, 2>>>() + number<(64 >> 1)>()
		+ int(three.held.held.v[0] + nested[0][0]);
}
