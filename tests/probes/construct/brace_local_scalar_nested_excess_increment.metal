// EXPECT: valid
// Refs #461: the ignored element i++ is type-checked, not run: Apple leaves i unchanged (diffcheck kernel
// step_value_ignored_brace).
kernel void k(device int* out [[buffer(0)]], constant int* in [[buffer(1)]]) { int i = in[0]; int x { { in[1], i++ } }; out[1] = x; out[2] = i; }
