// EXPECT: valid
// The names of a range-based for's binding have the types of an element of the range: sizeof(a) is 4 and
// sizeof(r1) is 16, and the loops over r0 and k run 4 and 5 times.
// DISASM-MATCH: OpUConvert %uint %ulong_4(_[0-9]+)?[^0-9_]
// DISASM-MATCH: OpUConvert %uint %ulong_16(_[0-9]+)?[^0-9_]
// DISASM-MATCH: OpULessThan %bool %[0-9]+ %uint_4(_[0-9]+)?[^0-9_]
// DISASM-MATCH: OpULessThan %bool %[0-9]+ %uint_5(_[0-9]+)?[^0-9_]
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };
struct S { uint c; uint k[5]; };
kernel void structured_binding_range_for_types(device uint *o [[buffer(0)]], device S *s [[buffer(1)]])
{
    P p[3] = { { o[0], 2u }, { 3u, 4u }, { 5u, 6u } };
    uint g[2][2][4] = {};
    S l[3] = { s[0], s[1], s[2] };
    uint n = 0u;
    for (auto [a, b] : p) n += a + b + uint(sizeof(a));
    for (thread auto& [r0, r1] : g)
        for (uint u : r0) n += u + uint(sizeof(r1));
    for (const auto [c, k] : l)
        for (uint u : k) n += u + c;
    o[1] = n;
}
