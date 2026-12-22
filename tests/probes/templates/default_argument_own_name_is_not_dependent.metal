// EXPECT: valid
// Refs #565. A default template argument does not see its own parameter: N is the struct.
// DISASM: OpConstant %uint 4
#include <metal_stdlib>
using namespace metal;
struct N { typedef uint b; };
template <typename T, int N = sizeof(N::b)> uint g(uint a) { return N; }
template <typename T> uint g(float a) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g<int>(1u); }
