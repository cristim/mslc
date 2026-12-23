// EXPECT: valid
// Refs #565 (values from clang++ -std=c++17). A class template's default argument is substituted with the
// signature that names the instance.
// DISASM: OpConstant %uint 2
#include <metal_stdlib>
using namespace metal;
template <typename T> struct S { typedef uint b; };
template <typename T, int N = sizeof(S<T>::b)> struct D { enum { v = N }; };
template <typename T> enable_if_t<(D<T>::v > 0), uint> g(uint a) { return 1u; }
template <typename T> uint g(float a) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g<int>(1u); }
