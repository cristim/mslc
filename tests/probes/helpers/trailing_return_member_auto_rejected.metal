// EXPECT: error is declared auto with no trailing return type
#include <metal_stdlib>
using namespace metal;
struct S { auto f() const { return 1.0f; } };
kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
