// EXPECT: error an operator overload is not lowered
// Apple takes operator!, and so does the language; mslc lowers the binary operators only and says so at the declaration.
struct V { float x; V operator!() const { return V{-x}; } };
kernel void operator_logical_not_lowered_rejected(device float* o [[buffer(0)]]) {
  V a = V{1.0};
  o[0] = a.x;
}
