// RUN: grid=16 local=16 cases=3
// A texture atomic on each side of an assignment: the right operand is sequenced before the left, so the
// index sees the texel after the right operand's increment. Each thread owns texel i and slots 2i, 2i+1,
// so the order shows in both the slot written and the value.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint *r [[buffer(0)]],
	uint i [[thread_position_in_grid]]) {
	uint2 g = uint2(i % 4, i / 4);
	r[2 * i + (t.atomic_fetch_add(g, 1u).x & 1)] = t.atomic_fetch_add(g, 1u).x;
}
