// EXPECT error a bfloat in a constant expression (or, if folded, valid with OpConstant %float 140288; never infinity)
#include <metal_stdlib>
using namespace metal;
constant float c = bfloat(70000.0f) * bfloat(2.0f);
kernel void k(device float* o [[buffer(0)]]) { o[0] = c; }
