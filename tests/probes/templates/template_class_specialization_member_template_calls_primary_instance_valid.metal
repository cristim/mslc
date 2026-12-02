// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: the same through a member function template of a specialization.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { static float f() { return 1.0f; } };
template <> struct Box<int> { template <typename U> static U g(U x) { return U(Box<float>::f()) + x; } };
template <> struct Box<uint> { static float f() { return 3.0f; } };
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]]) { out[i] = Box<int>::g(2.0f) + Box<uint>::f(); }
