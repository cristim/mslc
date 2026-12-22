// EXPECT: error the [[function_constant]] gate "g" is a float, half or vector computed from function constants
constant float s [[function_constant(0)]];
constant float g = s * 2.0f;
template <typename T> T f(T x, T y [[function_constant(g)]]) { return x; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = f(1.0f, 2.0f); }
