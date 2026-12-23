// EXPECT: valid
// Refs #565. clang++ refuses the first use, which mslc accepts; the signature still drops the candidate.
// DISASM: OpConstant %uint 2
#include <metal_stdlib>
using namespace metal;
struct Q { typedef uint b; };
template <typename X> using E = enable_if_t<(sizeof(X::b) > 0), uint>;
typedef E<Q> Seen;
template <typename T> E<T> g(uint a) { return 1u; }
template <typename T> uint g(float a) { return 2u; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g<Q>(1u); }
