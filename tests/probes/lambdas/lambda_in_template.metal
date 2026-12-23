// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint
// DISASM-MATCH: OpFunctionCall %float
// DISASM-MATCH: OpFAdd %float
// DISASM-MATCH: OpIAdd %uint
//
// A lambda in a function template (C++17 [expr.prim.lambda], [temp.inst]): each instance has its own closure type
// and body, and the captures and parameters may use the template's parameters. The two instances differ only in
// type. clang++: twice(2u) is 4, uint(twice(1.5f)) is 3.
#include <metal_stdlib>
using namespace metal;
template <typename T> T twice(T x) { auto f = [&](T y) { return x + y; }; return f(x); }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = twice(2u); o[1] = uint(twice(1.5f)); }
