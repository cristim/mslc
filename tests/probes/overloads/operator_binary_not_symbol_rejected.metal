// EXPECT: error an operator overload is not lowered
// Apple: overloaded 'operator!' must be a unary operator (has 2 parameters); mslc refuses it as an operator it does not lower.
struct V { float x; bool operator!(V o) const { return x == o.x; } };
kernel void operator_binary_not_symbol_rejected(device float* o [[buffer(0)]]) {
  o[0] = 1.0;
}
