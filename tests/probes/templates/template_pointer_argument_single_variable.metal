// EXPECT: valid
//
// Refs #341, #517: T* deduces from &a of a variable as it does from a local array.
#include <metal_stdlib>
using namespace metal;
template <typename T> float f(thread T* p) { return 1.0f; }
kernel void k(device float* out [[buffer(0)]]) { float a = 1.0f; out[0] = f(&a); }
