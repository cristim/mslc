// EXPECT error : the address of a packed reference passed as a pointer (Apple accepts it)
#include <metal_stdlib>
using namespace metal;
static float f(constant packed_float3* p) { return p->x + (*p).y; }
kernel void y5(constant packed_float3& c [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = f(&c); }
