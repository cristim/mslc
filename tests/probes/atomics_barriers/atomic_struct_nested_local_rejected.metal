// EXPECT: error holds an atomic and cannot be copied
#include <metal_stdlib>
using namespace metal;
struct C { atomic_uint n; uint x; };
struct D { C c; uint y; };
kernel void k(device uint* o [[buffer(0)]], device D* d [[buffer(1)]]) { D l = d[0]; o[0] = l.y; }
