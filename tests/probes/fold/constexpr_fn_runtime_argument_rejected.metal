// A constexpr local needs constant arguments.
// EXPECT: error "i" is read, which is not a constant
#include <metal_stdlib>
using namespace metal;

constexpr int sq(int x) { return x * x; }
kernel void other(device int* o [[buffer(0)]], uint i [[thread_position_in_grid]]) { constexpr int a = sq(i); o[0] = a; }
kernel void k(device int* o [[buffer(0)]]) { o[0] = 1; }
