// EXPECT: valid
// The V*W overload set of #462: a * 2.0 chooses operator*(V, float) and its result is read in place.
struct V { float x; };
struct W { float x; };
V operator*(V a, float s) { return V{a.x * s}; }
W operator*(V a, W b) { return W{a.x * b.x}; }
void useV(V v) {}
kernel void operator_overloads_returning_different_structs_read_in_place(device float* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  V a = V{float(g)};
  o[g] = (a * 2.0).x;
  useV(a * 2.0);
}
