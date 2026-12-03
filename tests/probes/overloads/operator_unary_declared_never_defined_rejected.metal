// EXPECT: error "operator unary-" is declared but never defined
// Apple compiles the call and leaves the symbol undefined; the by-name checks of a helper never see an operator call.
struct V { float x; };
V operator-(V a);
kernel void operator_unary_declared_never_defined_rejected(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = (-V{float(t)}).x;
}
