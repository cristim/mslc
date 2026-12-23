// EXPECT: valid
// fast::ilogb names the library's function, not the file's ilogb.
// DISASM-NOT: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
int ilogb(float a) { return 9; }
kernel void k(device int* o [[buffer(0)]], device const float* a [[buffer(1)]]) { o[0] = fast::ilogb(a[0]); }
