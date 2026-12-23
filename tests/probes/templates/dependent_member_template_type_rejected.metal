// EXPECT: error a member template named through "template" is not lowered as a type
// Refs #565.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct S { typedef uint b; };
template <typename T> uint g() { return uint(sizeof(typename S<T>::template I<uint>)); }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g<int>(); }
