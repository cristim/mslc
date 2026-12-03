// EXPECT: valid
// An operator+ only declared, for a type the call does not use, does not stop a call of the one it chooses.
struct V { float x; };
struct W { float x; };
W operator+(W a, W b);
V operator+(V a, V b) { return V{a.x + b.x}; }
kernel void operator_unused_prototype_beside_the_selected_overload(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = (V{float(t)} + V{1.0}).x;
}
