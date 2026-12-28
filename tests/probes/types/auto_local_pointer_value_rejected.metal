// EXPECT: error the pointer "p" declared with auto is only lowered for a pointer into a device or constant buffer
kernel void k(device float* o [[buffer(0)]]) {
  device auto* p = 1.0f;
}
