// EXPECT: error differ in the struct they return
// Apple chooses operator*(V, int) for a * 3 and reads .n (Apple 300 for a.x = 100). Which overload is chosen is
// known only once the operands are emitted, and the struct read through .x or .n depends on it, so mslc refuses
// the read rather than guess (assign the result to a variable first, as the diffcheck kernel does).
struct V { float x; };
struct W { int n; };
V operator*(V a, float s) { return V{a.x * s}; }
W operator*(V a, int s) { return W{int(a.x) * s}; }
kernel void operator_overloads_returning_different_structs_rejected(device float* o [[buffer(0)]]) {
  V a = V{100.0};
  o[0] = float((a * 3).n);
}
