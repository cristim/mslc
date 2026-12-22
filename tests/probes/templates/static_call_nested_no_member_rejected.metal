// EXPECT: error "S" has no static member, member type or enumerator named "I"
// Refs #555. "T::I::f" for a T without I is an error, not the namespace T's I.
#include <metal_stdlib>
using namespace metal;
namespace T { struct I { static uint f() { return 3u; } }; }
struct S { uint q; };
template <typename T> uint g() { return T::I::f(); }
kernel void m(device uint* o [[buffer(0)]]) { o[0] = g<S>(); }
