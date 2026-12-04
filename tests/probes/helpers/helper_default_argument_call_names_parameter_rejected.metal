// EXPECT: error default argument references parameter
// Parameter names inside a call expression in a default argument are rejected (Apple refuses).
#include <metal_stdlib>
using namespace metal;
constant int K = 3;
int g(int x) { return x + 1; }
float f(int K, int x = g(K)) { return float(x); }
kernel void k(device float* r [[buffer(0)]], uint idx [[thread_position_in_grid]]) { r[idx] = f(1); }
