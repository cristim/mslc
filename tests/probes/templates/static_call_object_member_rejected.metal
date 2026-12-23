// EXPECT: error "S" has a member function "f" that takes an object
// Refs #555. A non-static member function is not called through the type.
#include <metal_stdlib>
using namespace metal;
template <typename T> int g(int a) { return T::f(a); }
struct S { int x; int f(int a) const { return a; } };
kernel void m(device int* o [[buffer(0)]]) { o[0] = g<S>(o[1]); }
