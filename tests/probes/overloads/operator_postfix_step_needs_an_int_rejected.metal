// EXPECT: error is a postfix operator, whose second parameter is an int
// Apple: parameter of overloaded post-increment operator must have type 'int' (not 'float').
struct V { float x; V operator++(float) { return V{x}; } };
kernel void operator_postfix_step_needs_an_int_rejected(device float* o [[buffer(0)]]) {
  o[0] = 1.0;
}
