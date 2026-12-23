// EXPECT: valid
// MSL specification 2.12.2: a user function takes a struct of buffers by value, reads and writes through it, and
// passes it, or a struct in it, on.
// DISASM: OpFunctionCall
// DISASM: OpStore
#include <metal_stdlib>
using namespace metal;
struct C { float x; };
struct In { device float* q; };
struct Foo { const device float* p [[buffer(1)]]; constant C* c [[buffer(2)]]; In in; };

static void put(In in, uint i, float v) { in.q[i] = v; }
static void run(Foo f, uint i) { put(f.in, i, f.p[i] + f.c->x); }

kernel void k(Foo f, uint g [[thread_position_in_grid]])
{
	run(f, g);
}
