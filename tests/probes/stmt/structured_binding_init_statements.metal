// EXPECT: valid
// DISASM: OpSwitch
// DISASM: OpLoopMerge
// A structured binding in the init statement of an if, a switch and a for, and as the variable of a
// range-based for (C++17 [stmt.if], [stmt.switch], [stmt.for], [stmt.ranged]).
#include <metal_stdlib>
using namespace metal;
struct P { uint i; uint n; };
kernel void structured_binding_init_statements(device uint *o [[buffer(0)]])
{
    P items[2] = { { 1u, 2u }, { 3u, 4u } };
    if (auto [a, b] = items[0]; a < b) o[0] = b; else o[1] = a;
    switch (const auto [c, d] = items[1]; c) { case 3: o[2] = d; break; default: o[2] = c; }
    for (auto [i, n] = P{ 0u, 4u }; i < n; ++i) o[3] += i;
    for (thread auto& [x, y] : items) x += y;
    for (auto [x, y] : items) o[4] += x + y;
}
