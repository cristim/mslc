// EXPECT error : a uchar buffer passed where only a bool pointer is accepted
#include <metal_stdlib>
using namespace metal;
static bool r(const device bool* p) { return *p; }
kernel void x5(const device uchar* a [[buffer(0)]], device uint* o [[buffer(1)]]) { o[0] = uint(r(a)); }
