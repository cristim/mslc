// EXPECT valid : elements copied to locals for reference arguments, dynamic lane, nested swizzle, bool results of ++-free compound code
#include <metal_stdlib>
using namespace metal;
static void set(thread bool& r, bool v) { r = v; }
static void set3(thread bool3& r) { r = !r; }
static void f(device bool3* p, device bool* q, uint i)
{
	bool u = q[i];
	bool3 w = p[i];
	set(u, w.y);
	set3(w);
	q[i] = u;
	p[i] = w;
	p[i][i % 3u] = q[0];
	p[i].zy = bool2(true, q[1]);
	bool3 t = p[i];
	t.x = false;
	p[i + 1u] = t;
	q[3] = all(p[2]) || any(p->zy);
	q[4] = q[2] ? !q[5] : q[0] && p->z;
}
kernel void x3(device bool3* a [[buffer(0)]], device bool* b [[buffer(1)]], uint i [[thread_position_in_grid]]) { f(a, b, i); }
