// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %uint
//
// A generic lambda passed to a function template, with a copy whose original is written before the call.
// clang++: 8.
#include <metal_stdlib>
using namespace metal;
template <typename F> uint apply(F f) { return f(2u); }
kernel void k(device uint *o [[buffer(0)]]) { uint n = 4; auto g = [=](auto x) { return x * n; }; n = 9; o[0] = apply(g); }
