// EXPECT: valid
// Refs #565 (values from clang++ -std=c++17). An alias template's target is substituted with the signature.
// DISASM: OpConstant %uint 2
#include <metal_stdlib>
using namespace metal;
template <typename T> struct S { typedef uint b; };
template <typename X> using E = enable_if_t<(sizeof(S<X>::b) > 0), uint>;
template <typename T> E<T> g(uint a) { return 1u; }
template <typename T> uint g(float a) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g<int>(1u); }
