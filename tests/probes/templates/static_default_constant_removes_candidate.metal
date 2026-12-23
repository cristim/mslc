// EXPECT: valid
// Refs #555 (values from clang++ -std=c++17). "int N = T::n" for a T without n takes the template out of the
// candidates.
// DISASM: OpConstant %int 184
// DISASM: OpConstant %int 185
// DISASM-NOT: OpConstant %int 186
#include <metal_stdlib>
using namespace metal;
template <typename T, int N = T::n> int g(uint a) { return 186; }
template <typename T> int g(float a) { return 184; }
template <typename T, int N = T::n> int h(uint a) { return N; }
struct S { uint q; };
struct With { enum { n = 185 }; };
kernel void m(device int* o [[buffer(0)]]) { o[0] = g<S>(o[1]) + h<With>(o[1]); }
