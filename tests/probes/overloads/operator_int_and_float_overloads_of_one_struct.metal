// EXPECT: valid
// From the #109 review: V operator*(V, float) beside V operator*(V, int); a * 3 chooses the int one.
struct V { float x; };
V operator*(V a, float s) { return V{a.x * s}; }
V operator*(V a, int s) { return V{a.x * float(s) + 1.0}; }
kernel void operator_int_and_float_overloads_of_one_struct(device float* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
  V a = V{float(g)};
  o[g] = (a * 3).x;
}
