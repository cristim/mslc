// EXPECT: error "S" declares "I", which mslc cannot use
// Refs #555 (C++17 [temp.deduct]p8). S has the name, so the candidate is not dropped for another: mslc stops
// where it cannot use the member.
#include <metal_stdlib>
using namespace metal;
struct Q { enum E { ev = 3 }; };
struct S { typedef Q::E I; };
template <typename T> enable_if_t<(T::I::ev == 3), uint> pick(uint a) { return 1u; }
template <typename T> uint pick(float a) { return 2u; }
kernel void m(device uint* o [[buffer(0)]]) { o[0] = pick<S>(1u); }
