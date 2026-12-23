// EXPECT: error constexpr variable "x" must be initialized by a constant expression
constant float2 v [[function_constant(0)]];
kernel void k(device float* out [[buffer(0)]]) { constexpr float x = v.x; out[0] = x; }
