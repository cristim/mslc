// References to array<T, N> in device and constant memory (MSL 4, 2.12): locals and helper parameters read and
// write the buffer's own elements, so a wrong stride, offset or a copy changes the output.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=8 seed=1 cases=3 elems=512

struct S { array<uint, 4> v; array<array<uint, 3>, 2> m; };

static void put(device array<uint, 3> &r, uint x) { r[2] = r[0] + x; }
static uint sum(constant array<uint, 4> &r) { return r[0] + r[1] + r[2] + r[3]; }

kernel void std_array_reference_buffer(constant S &c [[buffer(0)]], device const S *s [[buffer(1)]],
    device S *d [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    d[i] = s[i];
    device array<uint, 4> &r = d[i].v;
    const device array<uint, 4> &q = s[i].v;
    r[1] = q[3] + r.size();
    r[i & 3] += sum(c.v);
    device array<array<uint, 3>, 2> &m = d[i].m;
    m[1][1] = q[0] + uint(sizeof(m));
    put(m[0], c.v[2]);
    put(d[i].m[1], q[2]);
    array<uint, 4> local = r;
    r[3] = local[0] ^ local[1];
}
