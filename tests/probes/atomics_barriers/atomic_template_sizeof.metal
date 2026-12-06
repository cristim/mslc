// EXPECT: valid
kernel void k(device uint *o [[buffer(0)]]) {
  o[0] = sizeof(atomic<int>) + sizeof(atomic<uint>) + sizeof(atomic<float>) - 8u;
}
