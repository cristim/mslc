// EXPECT: error "operator+" is declared but never defined
// Apple compiles the call and leaves the symbol undefined; the call is an operator call, which the by-name checks of a helper never see.
struct V { float x; };
V operator+(V a, V b);
kernel void operator_declared_never_defined_rejected(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = (V{float(t)} + V{1.0}).x;
}
