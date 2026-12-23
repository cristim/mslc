// EXPECT: error "S" declares "Mode", which mslc cannot use
// Refs #555 (C++17 [temp.deduct]p8). S has the name, so the candidate is not dropped for another: mslc stops
// where it cannot use the member.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint pick(uint a, typename T::Mode v) { return 1u; }
template <typename T> uint pick(float a, uint v) { return 2u; }
struct S { enum Mode { x = 1 }; };
kernel void m(device uint* o [[buffer(0)]]) { o[0] = pick<S>(1u, S::x); }
