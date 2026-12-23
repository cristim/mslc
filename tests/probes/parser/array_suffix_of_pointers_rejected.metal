// EXPECT: error is an array of pointers or references
// "device float *v[]" is a pointer to a pointer. It used to be read as "device float *v".
kernel void k(device float *v[] [[buffer(0)]], device float *o [[buffer(1)]]) { o[0] = v[0]; }
