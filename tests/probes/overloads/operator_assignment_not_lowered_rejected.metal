// EXPECT: error an operator overload is not lowered
// Apple takes operator=; mslc lowers the arithmetic, comparison, logical, compound, step, call and subscript operators, not this one.
struct V { float x; V operator=(V o) { return o; } };
kernel void operator_assignment_not_lowered_rejected(device float* o [[buffer(0)]]) {
  V a = V{1.0};
  o[0] = a.x;
}
