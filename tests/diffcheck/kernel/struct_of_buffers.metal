// RUN: grid=64 local=8 seed=1 cases=3
#include <metal_stdlib>
using namespace metal;

// MSL specification 2.12.2: buffers reached through a struct passed by value, one of them through a nested struct,
// bound at the members' own indices.
struct Inputs { const device float* a [[buffer(1)]]; constant float* table [[buffer(2)]]; };
struct All { Inputs in; device float* out [[buffer(0)]]; };

static float pick(const device float* v, uint i) { return v[(i * 5u + 1u) % 64u]; }

kernel void struct_of_buffers(All all, uint g [[thread_position_in_grid]])
{
	all.out[g] = pick(all.in.a, g) * 2.0 + all.in.table[(g * 7u + 3u) % 16u];
}
