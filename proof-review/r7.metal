// EXPECT valid: a offset 0; k offset 32 size 4 id 1; t offset 40; e offset 48 (alignas(16) member); encoded_length 64 alignment 32; sizeof 64 alignof 32
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> a; alignas(32) float k; texture2d<float> t; alignas(16) float e; };
static_assert(sizeof(R) == 64 && alignof(R) == 32, "layout");
kernel void k(constant R* r [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = r->k + (*r).e + r[0].a.read(uint2(0)).x + r->t.read(uint2(0)).x; }
