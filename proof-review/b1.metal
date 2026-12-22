// EXPECT error a bfloat in a constant expression (or, if folded, valid with OpConstant %ushort 16256; never ushort 0)
#include <metal_stdlib>
using namespace metal;
constant ushort c = as_type<ushort>(bfloat(1.0f));
kernel void k(device ushort* o [[buffer(0)]]) { o[0] = c; }
