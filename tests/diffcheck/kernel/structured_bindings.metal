// RUN: grid=16 local=8 cases=3 elems=640
// Structured bindings in every form: what a write through a reference binding changes, that a write to a copy
// leaves its source alone and a later write to the source leaves the copy alone, over device, constant,
// threadgroup and thread sources, nested arrays, metal::array, temporaries, the init statements of if, switch
// and for, a range-based for, a template and a member function; compared with Apple by value. Every output is
// an integer.
#include <metal_stdlib>
using namespace metal;
struct In { uint a; uint2 v; uint arr[3]; };
struct P { uint x; uint y; };
struct Row { uint a; uint k[3]; };
struct H { P p; void flip() { thread auto& [a, b] = p; const uint t = a; a = b; b = t; } };
P make(uint k) { return { k, k * 3u + 1u }; }
void bump(thread uint &x) { x += 5u; }
struct Cells { P x[2]; thread P& operator[](uint i) { return x[1u - i]; } };
struct Boxed { array<uint2, 2> v; uint z; };
constant P kP = { 4u, 5u };
constant uint kTable[3] = { 6u, 7u, 8u };
uint ends(array<uint2, 2> v) { return v[0].x + v[1].y * 10u; }
template <typename T> uint weigh(T value) { auto [x, y] = value; x += 1u; return x + y * 11u + value.x * 101u; }

kernel void structured_bindings(device In *d [[buffer(0)]], constant In &c [[buffer(1)]], device uint *o [[buffer(2)]],
    uint g [[thread_position_in_grid]], uint l [[thread_position_in_threadgroup]])
{
    device uint *out = o + g * 34u;

    // Copy of a device struct, then a reference to it.
    auto [ca, cv, carr] = d[g];
    device auto& [ra, rv, rarr] = d[g];
    ca += 2u;
    cv.y += ca;
    carr[2] += 7u;
    out[0] = d[g].a;
    out[1] = d[g].v.y;
    out[2] = d[g].arr[2];
    ra += 100u;
    rv.x ^= 9u;
    rarr[1] += rarr[0];
    out[3] = d[g].a + ca * 1000u;
    out[4] = d[g].v.x + cv.x;
    out[5] = d[g].arr[1] + carr[1];

    // Constant memory, by reference and by value.
    constant auto& [ka, kv, karr] = c;
    const auto [qa, qv, qarr] = c;
    out[6] = ka + kv.y * 3u + karr[2] * 5u + qa * 7u + qv.x + qarr[0];

    // Threadgroup memory.
    threadgroup In shared[8];
    shared[l] = d[g];
    threadgroup auto& [ta, tv, tarr] = shared[l];
    auto [ua, uv, uarr] = shared[l];
    ta += 3u;
    tarr[0] += 4u;
    ua += 50u;
    out[7] = shared[l].a * 2u + shared[l].arr[0] + ua + uarr[0];

    // C arrays, nested ones included.
    uint grid[2][3] = { { g, g + 1u, g + 2u }, { g + 3u, g + 4u, g + 5u } };
    auto [row0, row1] = grid;
    thread auto& [ref0, ref1] = grid;
    row0[1] += 40u;
    ref1[2] += 60u;
    grid[0][0] += 80u;
    out[8] = grid[0][1] + grid[1][2] * 100u + row0[0] * 10000u;
    out[9] = ref0[0] + row1[2] + row0[1];
    thread auto& [e0, e1, e2] = ref1;
    bump(e1);
    out[10] = grid[1][1] + e0 + e2;

    // metal::array, and an array of structs.
    array<uint2, 2> pairs = { uint2(g, 2u), uint2(3u, g + 4u) };
    auto [s] = pairs;
    thread auto& [t] = pairs;
    s[0].x += 10u;
    t[1].yx = uint2(20u, 30u);
    out[11] = pairs[0].x + s[0].x * 100u + pairs[1].x * 1000u + s[1].y * 100000u + t[0].y;
    P items[2] = { { g, 1u }, { 2u, g } };
    auto [i0, i1] = items;
    items[0].x += 9u;
    out[12] = i0.x + i1.y * 100u + items[0].x * 10000u;

    // Temporaries, direct and brace initialisation.
    auto [ma, mb] = make(g);
    const auto [na, nb](make(g + 1u));
    const thread auto& [pa, pb]{P{ g, 8u }};
    auto [fa, fb] = make(g + 2u);
    fa += 1u;
    out[13] = ma + mb * 10u + na * 100u + nb * 1000u;
    out[14] = pa + pb * 100u + fa * 1000u + fb * 100000u;

    // Members of a binding, nested bindings.
    P whole[1] = { { g, g + 7u } };
    thread auto& [first] = whole;
    thread auto& [wx, wy] = first;
    wx += wy;
    out[15] = whole[0].x;

    // Init statements and a range-based for.
    if (auto [a, b] = make(g); a % 2u == 0u) out[16] = b; else out[16] = a + b;
    switch (const auto [a, b] = make(g % 3u); a) { case 0: out[17] = b; break; default: out[17] = a * 10u + b; }
    uint sum = 0u;
    for (auto [i, n] = P{ 0u, g % 5u }; i < n; ++i) sum = sum * 3u + i + n;
    out[18] = sum;
    for (thread auto& [x, y] : items) x += y;
    for (auto [x, y] : items) { x += 1000u; sum += x * 3u + y; }
    out[19] = sum;
    out[20] = items[0].x + items[1].x * 1000u;

    // A template and a member function.
    out[21] = weigh(make(g));
    H h = { { g, g + 2u } };
    h.flip();
    out[22] = h.p.x * 100u + h.p.y;

    // The source is evaluated once.
    uint next = 0u;
    thread auto& [ox, oy] = items[next++];
    ox += 1u;
    out[23] = next + ox * 10u + items[0].x * 1000u + oy;

    // An array member's binding as a range, taken apart again, and measured.
    uint total = 0u;
    for (uint x : carr) total = total * 7u + x;
    auto [z0, z1, z2] = carr;
    carr[0] += 1u;
    out[24] = total + z2 * 3u;
    out[25] = z0 + z1 + carr[0] * 5u + uint(sizeof(carr)) * 1000u + uint(sizeof(cv)) * 100000u;

    // What an operator[] refers to is bound, not copied.
    Cells cells = { { { g, 1u }, { 2u, g } } };
    thread auto& [m0, m1] = cells[0u];
    const thread auto& [q0, q1] = cells[1u];
    m0 += 70u;
    cells.x[0].x += 5u;
    out[26] = cells.x[1].x + q0 * 100u + m1 * 1000u + q1 * 10000u;

    // Const sources, program constants, alignas, and a metal::array member passed whole.
    const P held = { g, 3u };
    thread auto& [h0, h1] = held;
    constant auto& [k0, k1] = kP;
    constant auto& [y0, y1, y2] = kTable;
    alignas(16) auto [al0, al1] = kP;
    al0 += g;
    out[27] = h0 + h1 * 100u + k0 * 1000u + k1 * 10000u;
    out[28] = y0 + y1 * 100u + y2 * 10000u + al0 * 100000u + al1 * 1000000u;
    Boxed boxed = { { { uint2(g, 2u), uint2(3u, 4u) } }, 9u };
    thread auto& [bv, bz] = boxed;
    out[29] = ends(bv) + bz * 1000u;

    // A vector and a packed vector, by component.
    uint3 vec = uint3(g, 2u, 3u);
    auto [v0, v1, v2] = vec;
    v0 += 10u;
    vec.y = 40u;
    packed_uint3 packed = uint3(g + 1u, 5u, 6u);
    const auto [w0, w1, w2] = packed;
    out[30] = v0 + v1 * 100u + v2 * 1000u + vec.y * 10000u + (w0 + w1 * 10u + w2 * 100u) * 1000000u;

    // The names of a range-based for's binding have the types of an element of the range.
    uint cube[2][2][4] = {};
    for (uint i = 0u; i < 16u; ++i) cube[i / 8u][(i / 4u) % 2u][i % 4u] = i + g;
    uint walked = 0u;
    for (auto [r0, r1] : cube) { for (uint u : r0) walked = walked * 3u + u; for (uint u : r1) walked += u * 7u; }
    out[31] = walked;
    for (thread auto& [r0, r1] : cube) { for (uint u : r1) walked += u; r0[3] += uint(sizeof(r0)); }
    out[32] = walked + cube[1][0][3] * 1000u;
    Row rows[2] = { { g, { 1u, 2u, 3u } }, { 4u, { 5u, g, 7u } } };
    uint mixed = 0u;
    for (const auto [a, k] : rows) { mixed += a * uint(sizeof(a)); for (uint u : k) mixed = mixed * 3u + u; }
    out[33] = mixed;
}
