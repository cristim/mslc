// EXPECT: error an operator overload is not lowered
// Apple takes operator++; mslc lowers the binary operators and + - ! ~ only, and says so at the declaration.
struct V { float x; V operator++() { return V{x + 1.0}; } };
kernel void operator_increment_not_lowered_rejected(device float* o [[buffer(0)]]) {
  V a = V{1.0};
  o[0] = a.x;
}
