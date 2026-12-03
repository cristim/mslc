// EXPECT: error a struct value is called, and its struct has no member operator()
// Apple: type 'V' does not provide a call operator.
struct V { float x; float operator+(V o) const { return x; } };
kernel void operator_call_without_member_rejected(device float* o [[buffer(0)]]) {
  V a = V{1.0};
  o[0] = a(2.0);
}
