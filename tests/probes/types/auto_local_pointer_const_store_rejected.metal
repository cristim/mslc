// EXPECT: error const
kernel void k(device float* o [[buffer(0)]]) {
  const device auto* p = o + 1;
  p[0] = 1.0f;
}
