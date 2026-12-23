// EXPECT: valid
// An operator on a struct of one pointer is not flattened, so it does not capture pointer arithmetic.
#include <metal_stdlib>
using namespace metal;
struct It { device float* p; };
static float operator+(It it, int i) { return it.p[i]; }
kernel void k(device float* o [[buffer(0)]]) { *(o + 1) = 1; }
