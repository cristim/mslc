// EXPECT: error the pointer "p" declared with auto is only lowered for a pointer into a device or constant buffer
kernel void k(device float* o [[buffer(0)]]) {
  float a[4] = {1, 2, 3, 4};
  thread auto* p = &a[1];
  o[0] = p[1];
}
