// RUN: grid=64 local=16 cases=3
// File-scope struct constants given in order: positional, S{...}, nested, an array of S and a list that stops
// early. The output depends on the field order, so a swapped or shifted field reads as a different value.
#include <metal_stdlib>
using namespace metal;

struct In { float x; int y; };
struct S { float a; int b; In n; float2 v; };

constant S g1 = {1.5f, 2, {3.0f, 4}, float2(5.0f, 6.0f)};
constant S g2 = S{7.0f, 8, In{9.0f, 10}, {11.0f, 12.0f}};
constant S g3[2] = { {1.0f, 2, {3.0f, 4}, float2(5.0f, 6.0f)}, {13.0f, 14, {15.0f, 16}, float2(17.0f, 18.0f)} };
constant S g4 = {21.0f};

kernel void struct_constant_positional_init(device float* o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
    float r = g1.a * 1.0f + float(g1.b) * 10.0f + float(g1.b) * 100.0f + g1.v.x + g1.v.y * 2.0f;
    r += g2.a + float(g2.b) * 3.0f + g2.v.y;
    r += g3[i & 1].a + float(g3[i & 1].b) * 2.0f + g3[i & 1].n.x * 4.0f + float(g3[i & 1].n.y) * 8.0f + g3[i & 1].v.y;
    r += g4.a + float(g4.b) + g4.v.x;
    o[i] = r;
}
