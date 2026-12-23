// EXPECT: valid
// "device array<T, N>&" and "constant" helper parameters take a member, a row, and a reference passed on.
// DISASM-MATCH: OpFunctionParameter %_ptr_PhysicalStorageBuffer__arr_uint_uint_4
// DISASM-MATCH: OpDecorate %[0-9A-Za-z_]+ Aliased
// DISASM-MATCH: OpDecorate %_arr_uint_uint_4[_0-9]* ArrayStride 4[^0-9]
#include <metal_stdlib>
using namespace metal;
struct E { float x; uint n; };
struct S { array<uint, 4> v; array<array<uint, 4>, 2> m; array<E, 2> e; };
static void put(device array<uint, 4> &r, uint i) { r[i] = 5; r[1] += r.size(); }
static void pass(device array<uint, 4> &r) { put(r, 2); }
static uint get(const device array<uint, 4> &r) { array<uint, 4> c = r; return c[0] + r[3]; }
static uint con(constant array<uint, 4> &r) { return r[1]; }
static void elem(device array<E, 2> &e) { e[1].n = 3; }
kernel void k(device S *s [[buffer(0)]], constant S &c [[buffer(1)]], device uint *o [[buffer(2)]],
    uint i [[thread_position_in_grid]]) {
    put(s->v, i);
    put(s->m[1], 0);
    pass(s[1].v);
    device array<uint, 4> &r = s->v;
    pass(r);
    elem(s->e);
    constant array<uint, 4> &k4 = c.v;
    o[0] = get(s->v) + get(r) + con(c.v) + con(c.m[1]) + con(k4);
}
