// EXPECT error : a const device bool pointer passed to a parameter that can change it
#include <metal_stdlib>
using namespace metal;
static void w(device bool* p) { *p = true; }
kernel void x4(const device bool* a [[buffer(0)]]) { w(a); }
