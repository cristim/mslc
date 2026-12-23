// EXPECT: error candidates: f(thread array<uint, 3>&), f(thread const array<array<uint, 2>, 4>&), f(array<float, 5>)
// MSL 2.12.1: the length of an array<T, N> is part of its type, so none of these takes an array<uint, 4>.
#include <metal_stdlib>
using namespace metal;
static uint f(thread array<uint, 3> &a) { return 1; }
static uint f(const thread array<array<uint, 2>, 4> &a) { return 2; }
static uint f(array<float, 5> a) { return 3; }
kernel void k(device uint *o [[buffer(0)]]) {
  array<uint, 4> x = { { 1, 2, 3, 4 } };
  o[0] = f(x);
}
