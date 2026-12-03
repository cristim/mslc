// EXPECT: error cannot be converted to the parameter type
// Apple: invalid operands to binary expression ('V' and 'V'). The overload the call needs is declared below it.
struct V { float x; };
struct W { float x; };
W operator+(W a, W b) { return W{a.x + b.x}; }
float use(V a) { return (a + a).x; }
V operator+(V a, V b) { return V{a.x + b.x}; }
kernel void operator_selected_overload_declared_below_use_rejected(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = use(V{float(t)});
}
