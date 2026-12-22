// EXPECT: error to a non-device atomic
#include <metal_stdlib>
using namespace metal;
void f(constant atomic_uint* a) { }
kernel void atomic_constant_pointer_parameter_rejected(device atomic_uint* p [[buffer(0)]]) { }
