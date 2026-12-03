// EXPECT: valid
// An overload of operator+ declared below the use, for another type, is not a candidate and not an error.
struct V { float x; };
struct W { float x; };
V operator+(V a, V b) { return V{a.x + b.x}; }
float use(V a) { return (a + a).x; }
W operator+(W a, W b) { return W{a.x + b.x}; }
kernel void operator_unrelated_overload_declared_below_the_use(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = use(V{float(t)});
}
