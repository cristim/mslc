// EXPECT: valid
// Refs #565. The same with T deduced from the argument: the first g drops out (clang++ -std=c++17 gives 2).
// DISASM: OpConstant %uint 2
#include <metal_stdlib>
using namespace metal;
template <typename T> struct S { typedef uint b; };
template <typename T> enable_if_t<(sizeof(S<T>::b) > 0), uint> g(T a) { return 1u; }
uint g(float a) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g(1u); }
