// An entry point's "T v[]" is "T *v": element i, not component i of the first element.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=7 cases=2 elems=64
struct S { uint a; uint4 b; };
uint second(constant uint4 v[]) { return v[1].y; }
kernel void entry_array_suffix(constant uint4 v[] [[buffer(1)]], device const S s[] [[buffer(2)]],
	device const uint in[] [[buffer(3)]], device uint out[] [[buffer(0)]], uint i [[thread_position_in_grid]]) {
	out[i] = v[i / 4].x + (*v).y + (v + 1)->z + s[i].b.w + (s + i)->a + s->a + in[i] + *(in + 1) + second(v)
		+ second(v + i / 8) + uint(sizeof(v) + sizeof(v[0]) + sizeof(*s));
}
