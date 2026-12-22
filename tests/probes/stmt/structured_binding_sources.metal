// EXPECT: valid
// Struct, metal::array, C array and nested array sources in device, constant, threadgroup and thread memory,
// with every declaration form ([dcl.struct.bind]; MSL 1.5). The values are compared with Apple's by execution in
// tests/diffcheck/kernel/structured_bindings.metal.
// DISASM: OpStore
#include <metal_stdlib>
using namespace metal;
struct In { uint a; uint2 v; float2x2 m; uint arr[2]; };
struct Out { In in; uint tail; };
Out make(uint k) { Out r = {}; r.tail = k; return r; }
void bump(thread uint &x) { x += 1u; }
kernel void structured_binding_sources(device Out *d [[buffer(0)]], constant Out &c [[buffer(1)]],
    device uint *o [[buffer(2)]], threadgroup Out *t [[threadgroup(0)]])
{
    device auto& [din, dt] = d[0];
    constant auto& [cin, ct] = c;
    threadgroup auto& [tin, tt] = t[0];
    const auto [ma, mt] = make(3u);
    thread auto&& [ra, rt] = make(4u);
    device auto& [la, lt] = d[1];
    const device auto& [ka, kt]{d[2]};
    auto [pa, pt](Out{ {}, 5u });
    device auto& [a, v, m, arr] = din;
    v.y += a; m[1] = float2(1.0, 2.0); arr[1] = cin.arr[0];
    auto [e0, e1] = arr;
    bump(e0); bump(rt); lt = e0 + e1 + v.x;
    uint grid[2][2] = { { 1u, 2u }, { 3u, 4u } };
    auto [row0, row1] = grid;
    thread auto& [n0, n1] = row1;
    array<uint2, 2> pairs = { uint2(1u, 2u), uint2(3u, 4u) };
    auto [s] = pairs;
    thread auto& [r] = pairs;
    r[1].x += s[0].y + row0[1] + n1;
    tt = dt + ct;
    o[0] = tt + mt + rt + ka.a + kt + pa.a + pt + pairs[1].x + tin.a + ma.a + ra.a + la.a + n0 + s[1].x + r[0].x;
}
