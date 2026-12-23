// EXPECT: error has no memory layout
// A cast to a pointer to a struct with a texture is refused whole.
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; device float* p; };
kernel void k(device uint* o [[buffer(0)]]) { ((device R*)o)->a; }
