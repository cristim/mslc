// EXPECT: error "S" has a member function "f" that takes an object
// Refs #555. Nor where the struct is declared above the template: the object is not passed as the first argument.
#include <metal_stdlib>
using namespace metal;
struct S { int x; int f(int a) const { return a + x; } };
template <typename T> int g(S s, int a) { return T::f(s, a); }
kernel void m(device int* o [[buffer(0)]]) { S s; s.x = 1; o[0] = g<S>(s, o[1]); }
