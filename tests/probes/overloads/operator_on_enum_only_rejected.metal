// EXPECT: error takes no struct parameter
// Apple accepts an operator on an enum and calls it (int operator|(E, E) below gives 45 for EA | EB). mslc lowers
// operators on structs only, and refuses the declaration rather than run the builtin operator.
enum E { EA = 1, EB = 2 };
int operator|(E a, E b) { return int(a) + int(b) + 40; }
kernel void operator_on_enum_only_rejected(device float* o [[buffer(0)]]) {
  o[0] = float(EA | EB);
}
