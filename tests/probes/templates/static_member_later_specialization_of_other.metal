// EXPECT: valid
// Refs #555. A member of one class template calls one of a specialization of another declared after both.
// DISASM: OpConstant %uint 188
#include <metal_stdlib>
using namespace metal;
template <int N> struct F { static uint v() { return 1u; } };
template <int N> struct G { static uint v() { return F<N - 1>::v() + 1u; } };
template <> struct F<0> { static uint v() { return 188u; } };
kernel void m(device uint* o [[buffer(0)]]) { o[0] = G<1>::v(); }
