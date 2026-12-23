// EXPECT: error non-static data member
// Refs #532. A member declared above hides the file-scope constant of its name.
#include <metal_stdlib>
using namespace metal;
constant int n = 4;
struct S { int n; static constexpr constant int k = n; };
kernel void m(device int* o [[buffer(0)]]) { o[0] = S::k; }
