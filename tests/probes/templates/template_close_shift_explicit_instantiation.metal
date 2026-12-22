// EXPECT: valid
// Refs #535. A parenthesis inside the arguments of an explicit instantiation is not its parameter list.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct Op { T v[N]; };
template <int N> int number() { return N; }
template <typename T> int size() { return 4; }
template int number<(64 >> 1)>();
template int size<Op<int, (8 >> 1)>>();
kernel void k(device int* o [[buffer(0)]]) { o[0] = number<32>() + size<Op<int, 4>>(); }
