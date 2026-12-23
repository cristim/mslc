// EXPECT: valid
// Refs #532. A static member function and a static data member of one instance, named in one function template.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { static constexpr constant int k = 2; T v; static int f() { return k; } };
template <typename T> int g() { return Box<T>::f() + Box<T>::k; }
kernel void m(device int* o [[buffer(0)]]) { Box<float> b; b.v = 1; o[0] = g<float>() + int(b.v); }
