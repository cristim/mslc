// C++17 [expr.const]: only what is evaluated decides whether an expression is constant, so the arm not chosen may
// call a function that is not constexpr; its return type is the arm's (#533).
// EXPECT: valid
// DISASM-MATCH: OpConstant %int 4444[^0-9]
// DISASM-NOT: OpFunctionCall
int f() { return 3; }
constant int g = true ? 4444 : f();
kernel void k(device int* out [[buffer(0)]]) { out[0] = g; }
