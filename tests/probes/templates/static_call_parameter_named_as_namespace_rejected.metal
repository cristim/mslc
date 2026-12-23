// EXPECT: error "S" has no static member, member type or enumerator named "f"
// Refs #555. The template parameter T hides namespace T: the namespace's f is not called for a type without one.
#include <metal_stdlib>
using namespace metal;
namespace T { int f() { return 1; } }
template <typename T> int g() { return T::f(); }
struct S { int x; };
kernel void m(device int* o [[buffer(0)]]) { o[0] = g<S>(); }
