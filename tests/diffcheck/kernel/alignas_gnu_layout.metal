// __attribute__((aligned)) on a typedef, an enum, an anonymous union and after the body of a class template, read and
// written through buffers, so the strides and offsets mslc gives them are compared with Apple's by the values that
// come back. Every leaf is a uint or an int: a float would let a NaN pass a tolerance check. alignof of aligned
// locals, one of them below its type's alignment, is written out as well.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=16 seed=7 cases=2 elems=16
// DIFFCHECK-BYTE-LAYOUT: inU mslc stores the anonymous union slot as bytes; the stride and the written values are still compared
// DIFFCHECK-BYTE-LAYOUT: outU mslc stores the anonymous union slot as bytes; the stride and the written values are still compared

typedef uint __attribute__((aligned(16))) u16;
enum __attribute__((aligned(16))) E { A, B, C };
struct T { uint a; };
typedef T T16 __attribute__((aligned(16)));
struct ST { uint c; u16 f; uint d; };
struct SA { uint c; u16 arr[4]; uint d; };
struct SE { uint c; E e; uint d; };
struct SS { uint c; T16 t; uint d; };
struct U { uint c; union { uint u; int i; } __attribute__((aligned(16))); uint d; };
template <typename V> struct Box { V v; } __attribute__((aligned(16)));
struct SB { uint c; Box<uint> b; uint d; };

kernel void alignas_gnu_layout(
	device const ST *inT [[buffer(0)]], device ST *outT [[buffer(1)]],
	device const SA *inA [[buffer(2)]], device SA *outA [[buffer(3)]],
	device const SE *inE [[buffer(4)]], device SE *outE [[buffer(5)]],
	device const SS *inS [[buffer(6)]], device SS *outS [[buffer(7)]],
	device const U *inU [[buffer(8)]], device U *outU [[buffer(9)]],
	device const SB *inB [[buffer(10)]], device SB *outB [[buffer(11)]],
	device uint *align [[buffer(12)]],
	uint i [[thread_position_in_grid]])
{
	outT[i].c = inT[i].c + 1u;
	outT[i].f = inT[i].f + 2u;
	outT[i].d = inT[i].d + 3u;
	outA[i].c = inA[i].c + 4u;
	outA[i].arr[0] = inA[i].arr[3];
	outA[i].arr[1] = inA[i].arr[2] + 5u;
	outA[i].arr[2] = inA[i].arr[1] + 6u;
	outA[i].arr[3] = inA[i].arr[0] + 7u;
	outA[i].d = inA[i].d + 8u;
	outE[i].c = inE[i].c + 9u;
	outE[i].e = (inE[i].c & 1u) != 0u ? B : C;
	outE[i].d = inE[i].d + 10u;
	outS[i].c = inS[i].c + 11u;
	outS[i].t.a = inS[i].t.a + 12u;
	outS[i].d = inS[i].d + 13u;
	outU[i].c = inU[i].c + 14u;
	outU[i].u = inU[i].u + 15u;
	outU[i].d = inU[i].d + 16u;
	outB[i].c = inB[i].c + 17u;
	outB[i].b.v = inB[i].b.v + 18u;
	outB[i].d = inB[i].d + 19u;
	uint v32 __attribute__((aligned(32))) = i;
	uint v2 __attribute__((aligned(2))) = i;
	u16 v16 = i;
	align[i] = uint(alignof(v32)) + (uint(alignof(v2)) << 8) + (uint(alignof(v16)) << 16) + (i << 24);
}
