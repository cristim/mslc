// EXPECT: error needs "typename" before a member named through a template parameter
// Refs #565. clang++ refuses the braced form.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct S { typedef uint b; };
template <typename T> enable_if_t<(S<T>::b{1u} > 0), uint> g(uint a) { return 1u; }
template <typename T> uint g(float a) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g<int>(1u); }
