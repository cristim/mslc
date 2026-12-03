// EXPECT: error is declared below this use
// Apple: invalid operands to binary expression ('V' and 'V'), since operator+ is declared after the use.
struct V { float x; };
float use(V a) { return (a + a).x; }
V operator+(V a, V b) { return V{a.x + b.x}; }
kernel void operator_declared_below_use_rejected(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = use(V{float(t)});
}
