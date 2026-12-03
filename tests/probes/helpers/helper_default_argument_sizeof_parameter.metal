// EXPECT: valid
// Refs #464: an unevaluated sizeof operand may name an earlier parameter; Apple accepts it.
#include <metal_stdlib>
using namespace metal;
float f(int a, int x = sizeof(a)) { return float(x); }
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = f(1); }
