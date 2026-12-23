// EXPECT: valid
// DISASM-MATCH: OpFunctionCall %float %[0-9]+ %[0-9]+ %float_1
// Refs cristim/mslc#548: a member function template that is not const is lowered.
struct S { float x; template <typename T> T g(T a) { return a; } };
kernel void k(device float *out [[buffer(0)]]) { S s; s.x = 1; out[0] = s.g(1.0f); }
