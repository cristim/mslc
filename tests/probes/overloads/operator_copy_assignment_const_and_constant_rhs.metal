// EXPECT: valid
// const-qualified operator= and constant-ref RHS both compile and dispatch cleanly.
struct C {
  float x;
  float operator=(const thread C& o) const thread { return x + o.x; }
};
struct K {
  float x;
  thread K& operator=(constant K& o) thread { x = o.x + 1.0f; return *this; }
};
kernel void operator_copy_assignment_const_and_constant_rhs(device float* o [[buffer(0)]],
    constant K* cbuf [[buffer(1)]], uint t [[thread_position_in_grid]]) {
  C c1{1.0f}, c2{float(t)};
  float cv = (c1 = c2);
  K k1{1.0f};
  k1 = cbuf[t];
  o[t] = cv + k1.x;
}
