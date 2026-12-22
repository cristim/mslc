// EXPECT: error which is not read from memory
// The 8 bytes a texture takes in the buffer are never read as one.
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; device float* p; };
kernel void k(device uint* o [[buffer(0)]]) { ((device R*)o)->a; }
