// EXPECT: error a half or float converts to bfloat only by a cast
// sqrt of a bfloat is a float, which does not convert back by itself. Apple: cannot initialize a bfloat with a float.
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat* a [[buffer(0)]]) { bfloat r = sqrt(a[0]); a[1] = r; }
