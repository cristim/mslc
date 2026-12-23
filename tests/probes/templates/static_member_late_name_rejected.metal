// EXPECT: error not a namespace
// "After::k" does not depend on a template parameter, so the template's definition has to see After.
#include <metal_stdlib>
using namespace metal;
template <typename T> int early() { return After::k + int(sizeof(T)); }
struct After { static constexpr constant int k = 7; };
kernel void m(device int* o [[buffer(0)]]) { o[0] = early<int>(); }
