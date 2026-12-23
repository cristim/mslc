// EXPECT: error "S" has no static member, member type or enumerator named "missing"
// Refs #555. A name T lacks is an error in a body.
#include <metal_stdlib>
using namespace metal;
template <typename T> int g() { return T::missing(1); }
struct S { static int f(int a) { return a; } };
kernel void m(device int* o [[buffer(0)]]) { o[0] = g<S>(); }
