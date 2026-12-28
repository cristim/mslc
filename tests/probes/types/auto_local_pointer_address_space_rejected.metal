// EXPECT: error the pointer "p" is declared in the device address space and given a pointer to constant memory
kernel void k(device float* o [[buffer(0)]], constant float* c [[buffer(1)]]) {
  device auto* p = c + 1;
  o[0] = p[0];
}
