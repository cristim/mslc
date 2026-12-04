// EXPECT: valid
// DISASM-NOT: OpConvertUToPtr
// auto from a local array deduces a thread pointer to its first element, as in Apple.
kernel void auto_local_from_array(device float *o [[buffer(0)]]) {
  float a[2] = {1.0, 2.0};
  auto b = a;
  o[0] = b[1];
}
