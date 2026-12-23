// RUN: grid=64 local=8 seed=1 cases=3
#include <metal_stdlib>
using namespace metal;

// Bools read and written through helper pointer parameters in device and constant memory. Each thread
// writes only its own element of each buffer.
struct Flags { bool a; bool2 b; uint n; };

static bool rd(const device bool* p, uint i) { return p[i]; }
static void flip(device bool* p, uint i) { p[i] = !p[i]; }
static void forward(device bool* p, uint i) { flip(p + i, 0u); }
static uint pick(const device bool* p, uint i) { return p[i] ? 1u : 0u; }
static uint pick(const device uint* p, uint i) { return p[i] & 255u; }
static void mix2(device bool2* p, uint i) { p[i].x = !p[i].y; p[i] = !p[i]; }
static void mix3(device bool3* p, uint i) { p[i] = !p[i]; (p + i)->y = p[i].z; }
static void mix4(device bool4* p, uint i) { p[i].wz = p[i].xy; }
static uint bits(constant bool4* p, uint i) { return uint(p[i].x) + uint(p[i].y) * 2u + uint(p[i][2]) * 4u + uint(p[i].w) * 8u; }
static void member(device Flags* p, uint i) { p[i].a = !p[i].b.x; p[i].b[1] = p[i].a; p[i].n = uint(p[i].b.y); }

kernel void helper_bool_pointer_parameters(device bool* a [[buffer(0)]],
                                           const device bool* b [[buffer(1)]],
                                           device bool2* v2 [[buffer(2)]],
                                           device bool3* v3 [[buffer(3)]],
                                           device bool4* v4 [[buffer(4)]],
                                           constant bool4* c4 [[buffer(5)]],
                                           const device uint* u [[buffer(6)]],
                                           device Flags* f [[buffer(7)]],
                                           device uint* o [[buffer(8)]],
                                           uint g [[thread_position_in_grid]])
{
	forward(a, g);
	mix2(v2, g);
	mix3(v3, g);
	mix4(v4, g);
	member(f, g);
	o[g] = uint(rd(a, g)) + pick(b, g) * 2u + uint(rd(&b[1], g)) * 4u + pick(u, g) * 8u + bits(c4, g) * 2048u;
}
