// EXPECT: error (loud, no crash): a template deducing the array length or element, and a whole array as an auto alias
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> T f(array<texture2d<T>, N> t) { return t[0].read(uint2(0)).x; }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 2> t) { o[0] = f(t); }
