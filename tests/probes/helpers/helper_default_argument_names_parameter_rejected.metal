// EXPECT: error default argument references parameter
// Refs #464: Apple: "default argument references parameter 'K'", though a file-scope K exists.
#include <metal_stdlib>
using namespace metal;
constant int K = 3;
float f(int K, int x = K) { return float(x); }
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = f(1); }
