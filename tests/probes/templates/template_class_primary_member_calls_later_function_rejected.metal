// EXPECT: error is called before it is declared
// Refs #416: the primary's members do not see a function declared after the primary (Apple: undeclared identifier).
#include <metal_stdlib>
using namespace metal;
template <typename T> struct Box { static float f() { return later(); } };
float later() { return 5.0f; }
template <> struct Box<int> { static float f() { return 2.0f; } };
kernel void k(device float* out [[buffer(0)]], uint i [[thread_position_in_grid]]) { out[i] = Box<float>::f() + Box<int>::f(); }
