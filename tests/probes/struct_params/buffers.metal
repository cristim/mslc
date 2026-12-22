// EXPECT: valid
// MSL specification 2.12.2: a struct of buffers, a member read and another written; a member without an attribute
// takes the lowest free index, as a parameter does.
// REFLECT: "metal_index": 3, "descriptor"
// REFLECT: "name": "f.p"
// REFLECT: "name": "f.in.q"
// DISASM: OpStore
#include <metal_stdlib>
using namespace metal;
struct C { float x; };
struct In { device float* q; };
struct Foo { const device float* p [[buffer(3)]]; constant C* c [[buffer(4)]]; In in; };

kernel void k(Foo f, uint g [[thread_position_in_grid]])
{
	f.in.q[g] = f.p[g] + f.c->x;
}
