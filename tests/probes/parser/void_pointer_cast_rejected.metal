// EXPECT: error a cast to a qualified, pointer or reference type is not supported
kernel void void_pointer_cast_rejected(device float *o [[buffer(0)]]) {
  device void *p = (device void *)o;
}
