// EXPECT: valid
// DISASM: OpStore
// Refs #416: typename before a member type of a plain struct is legal C++ and Apple accepts it.
#include <metal_stdlib>
using namespace metal;
struct S { typedef float C; };
kernel void k(device float* out [[buffer(0)]]) { typename S::C x = 2.0f; out[0] = x; }
