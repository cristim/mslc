// EXPECT: error a conditional with one temporary arm is not lowered as the source of a class with a copy constructor
// Refs #553: C++ copies q here at most once; the lowering ran the copy constructor twice (3 for clang++'s 2).
#include <metal_stdlib>
using namespace metal;
template <typename T> struct P { T a; P() {} P(thread const P &o) : a(o.a + T(1)) {} };
kernel void ctad_mixed_conditional_rejected(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	P<uint> q;
	q.a = 1u;
	P p(i > 4u ? q : P<uint>(q));
	o[i] = p.a;
}
