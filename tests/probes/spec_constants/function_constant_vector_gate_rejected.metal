// EXPECT: error the [[function_constant]] gate "v" is a vector; a gate is a scalar
constant bool2 v [[function_constant(0)]];
kernel void k(device int* out [[buffer(0)]], device int* more [[buffer(1), function_constant(v)]]) { out[0] = 1; }
