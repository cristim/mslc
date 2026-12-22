// EXPECT: error cannot store to "t", a constant declared at file scope
constant float s [[function_constant(0)]];
constant float t = s * 2.0f;
kernel void k(device float* out [[buffer(0)]]) { t = 1.0f; out[0] = t; }
