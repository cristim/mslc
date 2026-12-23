// EXPECT: error redefinition of "k"
// C++: host names do not make two functions of one name and one parameter list overloads.
#include <metal_stdlib>
using namespace metal;
[[host_name("k1")]] kernel void k(device uint* o [[buffer(0)]]) { o[0] = 1; }
[[host_name("k2")]] kernel void k(device uint* p [[buffer(1)]]) { p[0] = 2; }
