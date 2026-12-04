// EXPECT: valid
// An unevaluated sizeof operand that is not pre-folded still accepts a parameter name (Apple accepts).
#include <metal_stdlib>
using namespace metal;
float f(int a, int x = sizeof(a + 1)) { return float(x); }
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = f(1); }
