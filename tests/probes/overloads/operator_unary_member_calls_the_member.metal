// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %_struct_[0-9]+ %[0-9]+ %[0-9]+
// DISASM-NOT: OpFNegate %_struct
// Unary - ! ~ + on a struct are the call of the member operator function, and the minus beside a binary minus is a
// different function of the same struct.
struct V { float x;
  V operator-() const { return V{-x}; }
  V operator-(V o) const { return V{x - o.x}; }
  bool operator!() const { return x == 0.0; }
  V operator+() const { return V{x}; }
  V operator~() const { return V{x * 2.0}; }
};
kernel void operator_unary_member_calls_the_member(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  V a = V{float(t)};
  V b = -a - -(-a);
  o[t] = b.x + (!a ? 1.0 : 2.0) + (+a).x + (~a).x;
}
