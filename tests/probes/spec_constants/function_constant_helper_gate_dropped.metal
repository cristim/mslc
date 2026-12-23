// EXPECT: valid
// REFLECT-NOT: function_constants
//
// A parameter of a helper or a function template drops its attributes, a gate included, so one that no entry
// point could take is accepted on both.
constant float s [[function_constant(0)]];
constant float g = s * 2.0f;
static float h(float x, float y [[function_constant(g)]]) { return x; }
template <typename T> T f(T x, T y [[function_constant(g)]]) { return x; }
kernel void k(device float* out [[buffer(0)]]) { out[0] = h(1.0f, 2.0f) + f(1.0f, 2.0f); }
