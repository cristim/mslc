// EXPECT: error anonymous union
// Refs #532. An anonymous union has no static data member ([class.union.anon]).
#include <metal_stdlib>
using namespace metal;
struct S { union { static constexpr constant int k = 1; int z; float f; }; };
kernel void m(device int* o [[buffer(0)]]) { o[0] = S::k; }
