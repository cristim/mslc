// The same for a constexpr local of the template.
// EXPECT: valid
// DISASM-MATCH: OpConstant %int 15[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int f(int a, int b) { return a * 10 + b; }
template<int N> int t0() { return N; }
constexpr int f(int a, int b = 5);
template<int N> int t1() { constexpr int q = f(1); return q + N; }
kernel void k(device int* o [[buffer(0)]]) { o[0] = t0<1>(); o[1] = t1<2>(); }
