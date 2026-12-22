// EXPECT valid : the pointer passed on from a helper as p, p + n, &p[n], n + p, p - n and a conditional; template, member function, typedef, using
#include <metal_stdlib>
using namespace metal;
typedef bool3 mask;
using flag = bool;
static bool leaf(device flag* p) { *p = !*p; return p[1]; }
static bool leaf3(const device mask* p) { return p->z; }
template<typename T> static T get(constant T* p, int n) { return *(p + n); }
template<typename T> static void put(device T* p, T v) { p[0] = v; }
struct S { bool m; bool run(device bool* p, uint i) thread { m = p[i]; return leaf(p + i) != m; } };
static bool mid(device bool* p, const device bool3* q, uint i)
{
	return leaf(p) || leaf(p + i) || leaf(&p[i]) || leaf(2 + p) || leaf(p - 1) || leaf(i > 1u ? p : &p[3])
		|| leaf3(q) || leaf3(q + i) || leaf3(&q[i]);
}
kernel void x2(device bool* a [[buffer(0)]], device bool3* b [[buffer(1)]], constant bool4* c [[buffer(2)]], constant bool* d [[buffer(3)]],
	device uint* o [[buffer(4)]], uint i [[thread_position_in_grid]])
{
	S s;
	s.m = false;
	put(b + 1, bool3(true, false, i > 1u));
	put(a, i == 3u);
	o[i] = uint(mid(a + 1, b, i)) + uint(get(c, 1).w) + uint(get(d + 2, -1)) + uint(s.run(a, i));
}
