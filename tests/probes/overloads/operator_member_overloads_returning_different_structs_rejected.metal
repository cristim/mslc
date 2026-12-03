// EXPECT: error differ in what they return
// Apple chooses operator-(int) for m - 4 and reads .n. Which member is chosen is known only once the operands are
// emitted, so mslc refuses the read rather than guess (assign the result to a variable first).
struct V { float x; };
struct W { int n; };
struct M { float x; V operator-(float s) const { return V{x - s}; } W operator-(int s) const { return W{int(x) - s}; } };
kernel void operator_member_overloads_returning_different_structs_rejected(device float* o [[buffer(0)]]) {
  M m = M{100.0};
  o[0] = float((m - 4).n);
}
