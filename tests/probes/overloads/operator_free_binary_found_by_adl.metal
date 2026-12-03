// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %_struct_[0-9]+ %[0-9]+ %float_2 %[0-9]+
// A free operator in the struct's namespace is found through argument-dependent lookup, with the scalar first.
namespace ns {
  struct V { float x; };
  V operator*(float s, V v) { return V{s * v.x}; }
}
kernel void operator_free_binary_found_by_adl(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  ns::V a = ns::V{float(t)};
  o[t] = (2.0 * a).x;
}
