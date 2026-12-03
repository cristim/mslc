// EXPECT: error is declared but never defined
// The overload the call chooses has no body; the one beside it does.
struct V { float x; };
struct W { float x; };
V operator+(V a, V b);
W operator+(W a, W b) { return W{a.x + b.x}; }
kernel void operator_selected_overload_declared_only_rejected(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = (V{float(t)} + V{1.0}).x;
}
