// EXPECT: error takes no struct parameter
// Apple calls E operator~(E) for ~EA (8003 below); mslc refuses the declaration rather than run the builtin ~.
enum E { EA = 1, EB = 2 };
E operator~(E a) { return E(int(a) + 7); }
kernel void operator_unary_on_enum_only_rejected(device float* o [[buffer(0)]]) {
  o[0] = float(int(~EA));
}
