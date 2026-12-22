// EXPECT: valid
// Refs #565. In a default template argument only the parameters before it are in scope: U is the struct.
// DISASM: OpConstant %uint 4
#include <metal_stdlib>
using namespace metal;
struct U { typedef uint b; };
template <typename T> struct S { typedef uint b; };
template <typename T, int N = sizeof(S<U>::b), typename U = int> uint g(uint a) { return N; }
template <typename T> uint g(float a) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g<int>(1u); }
