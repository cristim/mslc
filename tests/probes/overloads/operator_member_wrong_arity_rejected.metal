// EXPECT: error is a binary operator and must take one parameter
// Apple: overloaded 'operator+' must be a unary or binary operator.
struct V { float x; V operator+(V a, V b) const { return V{a.x + b.x}; } };
kernel void operator_member_wrong_arity_rejected(device float* o [[buffer(0)]]) {
  o[0] = 1.0;
}
