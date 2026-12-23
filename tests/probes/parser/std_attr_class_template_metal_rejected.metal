// EXPECT: error the attribute "buffer" cannot be written here
// An attribute in the head of a class template is read, also where it names a parameter.
#include <metal_stdlib>
using namespace metal;
template <int N> struct [[buffer(N)]] A { uint a; };
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
