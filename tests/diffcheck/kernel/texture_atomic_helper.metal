// RUN: grid=16 local=16 cases=3
// A texture atomic inside a helper the texture is passed to, two calls deep. Each thread owns one texel.
#include <metal_stdlib>
using namespace metal;
static uint bump(texture2d<uint, access::read_write> t, uint2 g, uint by) { return t.atomic_fetch_add(g, by).x; }
static uint twice(uint2 g, texture2d<uint, access::read_write> u) { return bump(u, g, 3u) + 2u * bump(u, g, 5u); }
kernel void k(texture2d<uint, access::read_write> t [[texture(0)]], device uint *r [[buffer(0)]],
	uint i [[thread_position_in_grid]]) {
	uint2 g = uint2(i % 4, i / 4);
	r[2 * i] = twice(g, t);
	r[2 * i + 1] = t.atomic_load(g).x;
}
