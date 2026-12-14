// A union-typed field of a struct in a buffer, alone, after an alignas and as an array, and a struct with an
// anonymous union as a field: offsets, strides and the written values are compared with Apple's. Every leaf is a
// uint or an int.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=16 seed=19 cases=2 elems=16
// DIFFCHECK-BYTE-LAYOUT: inS mslc stores the union as bytes; the stride and the written values are still compared
// DIFFCHECK-BYTE-LAYOUT: outS mslc stores the union as bytes; the stride and the written values are still compared
// DIFFCHECK-BYTE-LAYOUT: inT mslc stores the union as bytes; the stride and the written values are still compared
// DIFFCHECK-BYTE-LAYOUT: outT mslc stores the union as bytes; the stride and the written values are still compared

union U { uint u; int i; };
union alignas(16) A { uint u; int i; };
struct W { uint c; union { uint2 v; uint first; }; };
struct S { uint head; U one; A wide; U many[3]; uint tail; };
struct T { uint head; W w[2]; uint tail; };

kernel void union_field_layout(
	device const S *inS [[buffer(0)]], device S *outS [[buffer(1)]],
	device const T *inT [[buffer(2)]], device T *outT [[buffer(3)]],
	device uint *sizes [[buffer(4)]],
	uint i [[thread_position_in_grid]])
{
	outS[i].head = inS[i].head + 1u;
	outS[i].one.i = inS[i].one.i >> 1;
	outS[i].wide.u = uint(inS[i].wide.i) + 2u;
	outS[i].many[0].u = inS[i].many[2].u;
	outS[i].many[1].i = inS[i].many[0].i >> 2;
	outS[i].many[2].u = inS[i].many[1].u + 3u;
	outS[i].tail = inS[i].tail + 4u;

	outT[i].head = inT[i].head + 5u;
	outT[i].w[0].c = inT[i].w[1].c;
	outT[i].w[0].v = inT[i].w[1].v.yx;
	outT[i].w[1].c = inT[i].w[0].first;
	outT[i].w[1].v = inT[i].w[0].v + uint2(6u, 7u);
	outT[i].tail = inT[i].tail + 8u;
	sizes[i] = uint(sizeof(S)) + (uint(sizeof(T)) << 8) + (uint(sizeof(W)) << 16);
}
