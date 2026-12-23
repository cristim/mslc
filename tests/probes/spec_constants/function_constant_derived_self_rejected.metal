// EXPECT: error the constant "t" is initialised from itself
constant float s [[function_constant(0)]];
constant float t = t * s;
kernel void k(device float* out [[buffer(0)]]) { out[0] = t; }
