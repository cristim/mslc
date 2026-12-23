// EXPECT: error the [[function_constant]] gate "g" is a float, half or vector computed from function constants
// A gate is a bool known when the function is made; a derived float is computed at run time.
constant float s [[function_constant(0)]];
constant float g = s * 2.0f;
kernel void k(device int* out [[buffer(0)]], device int* more [[buffer(1), function_constant(g)]]) { out[0] = 1; }
