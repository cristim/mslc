// EXPECT: valid
// A unary operator- only declared, for a type the call does not use, does not stop a call of the one it chooses.
struct V { float x; };
struct W { float x; };
W operator-(W a);
V operator-(V a) { return V{-a.x}; }
kernel void operator_unary_unused_prototype_beside_the_selected_overload(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = (-V{float(t)}).x;
}
