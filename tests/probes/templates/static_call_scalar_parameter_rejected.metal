// EXPECT: error "float" has no static member, member type or enumerator named "f"
// Refs #555. A type that is not a struct has no members, whatever a namespace of the parameter's name holds.
#include <metal_stdlib>
using namespace metal;
namespace T { int f() { return 1; } }
template <typename T> int g() { return T::f(); }
kernel void m(device int* o [[buffer(0)]]) { o[0] = g<float>(); }
