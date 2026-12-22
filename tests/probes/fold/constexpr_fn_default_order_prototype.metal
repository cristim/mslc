// A default argument calls what is declared above the declaration that wrote it, not above the definition.
// EXPECT: valid
// DISASM-MATCH: OpConstant %int 11[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int h(float) { return 1; }
constexpr int f(int a, int b = h(1));
constexpr int h(int) { return 2; }
constexpr int f(int a, int b) { return a * 10 + b; }
static_assert(f(1) == 11, "the default sees h(float) only");
kernel void k(device int* o [[buffer(0)]]) { constexpr int y = f(1); o[0] = y; o[1] = f(1); }
