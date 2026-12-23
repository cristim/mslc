// EXPECT: valid
// Refs #555. A member of a class template calls one of a specialization declared after the primary, by recursion.
// DISASM: OpConstant %uint 187
#include <metal_stdlib>
using namespace metal;
template <int N> struct F { static uint v() { return F<N - 1>::v() + 1u; } };
template <> struct F<0> { static uint v() { return 187u; } };
kernel void m(device uint* o [[buffer(0)]]) { o[0] = F<2>::v(); }
