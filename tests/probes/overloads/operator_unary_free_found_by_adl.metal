// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %_struct_[0-9]+ %[0-9]+ %[0-9]+
// A free unary operator in the struct's namespace is found through argument-dependent lookup.
namespace ns {
  struct V { float x; };
  V operator-(V v) { return V{-v.x}; }
}
kernel void operator_unary_free_found_by_adl(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  ns::V a = ns::V{float(t)};
  o[t] = (-a).x;
}
