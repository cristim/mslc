// A default argument that a redeclaration adds calls what is declared above that redeclaration.
// EXPECT: valid
// DISASM-MATCH: OpConstant %int 12[^0-9]
#include <metal_stdlib>
using namespace metal;

constexpr int h(float) { return 1; }
constexpr int f(int a, int b) { return a * 10 + b; }
constexpr int h(int) { return 2; }
constexpr int f(int a, int b = h(1));
static_assert(f(1) == 12, "the default sees h(int)");
kernel void k(device int* o [[buffer(0)]]) { constexpr int y = f(1); o[0] = y; o[1] = f(1); }
