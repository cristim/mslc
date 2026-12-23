// EXPECT: error is not lowered through this object expression
// The parser does not know the type of a call's result, so "make().k" is left to be written "S::k".
#include <metal_stdlib>
using namespace metal;
struct S { int x; static constexpr constant int k = 1; };
S make() { S s = { 2 }; return s; }
kernel void m(device int* o [[buffer(0)]]) { o[0] = make().k; }
