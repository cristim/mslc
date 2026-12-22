// EXPECT: valid
// Bindings of a function template whose source type is dependent, and in a member function, where thread auto& writes
// the object's own member ([dcl.struct.bind]).
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };
struct H { P p; void swap() { thread auto& [x, y] = p; const uint t = x; x = y; y = t; } };
template <typename T> struct Box { T first; T second; };
template <typename T> uint sum(T value) { auto [x, y] = value; return x + y * 10u; }
kernel void structured_binding_dependent(device uint *o [[buffer(0)]])
{
    H h = { { o[0], o[1] } };
    h.swap();
    uint v[2] = { o[2], o[3] };
    Box<uint> w = { o[4], o[5] };
    o[6] = sum(h.p) + sum(w);
    auto [m, n] = v;
    o[7] = m + n;
}
