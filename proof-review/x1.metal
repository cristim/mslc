// EXPECT valid : arrow reads and writes on every boolN parameter, conditional of parameters, comparisons, const pointers, compound steps
#include <metal_stdlib>
using namespace metal;
static bool a2(const device bool2* const p, const device bool2* q, uint i) { return (i > 2u ? p : q)->y && p->x && (p + i)->y && p != q; }
static bool a3(device bool3* p, constant bool3* c, uint i) { p->z = c->x; (p + i)->xy = c->zy; return p->z || all(*c) || any(p->xy); }
static void a4(device bool4* p, uint i) { p->zw = p->xy; *(p + 1) = bool4(i & 1u, true, false, i > 2u); (*p).x = (p - 1)->w; }
kernel void x1(device bool2* a [[buffer(0)]], const device bool2* b [[buffer(1)]], device bool3* c [[buffer(2)]],
	constant bool3* d [[buffer(3)]], device bool4* e [[buffer(4)]], device uint* o [[buffer(5)]], uint i [[thread_position_in_grid]])
{
	a4(e + 1, i);
	o[i] = uint(a2(a, b, i)) + uint(a2(b + 1, &a[i], i)) + uint(a3(c, d + 1, i)) + uint(a3(i > 1u ? c : c + 2, &d[1], i));
}
