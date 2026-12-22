// EXPECT: valid
// MSL specification 2.12.2: a member that points at an argument buffer goes by its own name in both of its
// reflection entries.
// REFLECT: "kind": "Buffer", "metal_index": 1, "descriptor": { "set": 0, "binding": 0 }, "member": 1, "param_index": 0, "name": "m"
// REFLECT: "kind": "ArgumentBuffer", "metal_index": 1, "param_index": 0, "name": "m"
// REFLECT-NOT: "name": "a.
#include <metal_stdlib>
using namespace metal;
struct M { texture2d<float> t [[id(0)]]; device float* p [[id(1)]]; };
struct A { constant M* m [[buffer(1)]]; device float* o [[buffer(0)]]; };

kernel void k(A a, uint g [[thread_position_in_grid]])
{
	a.o[g] = a.m->p[g] + a.m->t.read(uint2(g)).x;
}
