// EXPECT: valid
// A template of the file's is likewise the only candidate.
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
template<typename T> uint interleave(T a, T b) { return uint(a) | (uint(b) << 16); }
kernel void k(device uint* o [[buffer(0)]]) { o[0] = interleave(o[1], o[2]); }
