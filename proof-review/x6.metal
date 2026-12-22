// EXPECT valid : bool*, uchar*, bool4*, uchar4* and packed_uchar3* helpers in one module, chosen by type; bool struct and enum pointers beside them
#include <metal_stdlib>
using namespace metal;
enum class E : uchar { A, B };
struct B { bool v; bool3 w; };
static uint f(const device bool* p) { return uint(*p); }
static uint f(const device uchar* p) { return uint(*p); }
static uint f(const device bool4* p) { return uint(p->w); }
static uint f(const device uchar4* p) { return uint(p->w); }
static uint f(const device packed_uchar3* p) { return uint(p->z); }
static uint f(const device bool3* p) { return uint(p->z); }
static uint f(const device B* p) { return uint(p->v) + uint(p->w.z) + uint(p[1].v); }
static uint f(const device E* p) { return *p == E::B ? 1u : 0u; }
kernel void x6(const device bool* a [[buffer(0)]], const device uchar* b [[buffer(1)]], const device bool4* c [[buffer(2)]],
	const device uchar4* d [[buffer(3)]], const device packed_uchar3* e [[buffer(4)]], const device bool3* g [[buffer(5)]],
	const device B* h [[buffer(6)]], const device E* k [[buffer(7)]], device uint* o [[buffer(8)]])
{
	o[0] = f(a) + f(b) * 2u + f(c) * 4u + f(d) * 8u + f(e) * 16u + f(g) * 32u + f(h) * 64u + f(k) * 128u;
}
