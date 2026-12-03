// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #416: instances of one class template call each other whichever definition was written first: an
// explicit specialization calls an instance of the primary with another specialization after it.
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { static float f() { return 1.0f; } };
template <> struct Box<int> { static float f() { return Box<float>::f() + 1.0f; } };
template <> struct Box<uint> { static float f() { return 3.0f; } };
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]]) { out[i] = Box<float>::f() + Box<int>::f() + Box<uint>::f(); }
