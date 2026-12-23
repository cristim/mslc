// EXPECT: valid
// DISASM: OpFunctionCall
// The default constructor runs for each element: s[1].x is 3.
struct S { float x; S() { x = 3.0; } };
kernel void local_array_constructor_struct_unfilled(device float *o [[buffer(0)]]) {
  S s[2];
  o[0] = s[1].x;
}
