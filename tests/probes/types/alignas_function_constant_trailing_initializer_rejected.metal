// EXPECT: error initialiser
//
// A function constant takes no initialiser, with or without alignas; Apple also rejects it ("cannot have an initializer").
constant float kScale [[function_constant(0)]] alignas(16) = 1.0f;
kernel void alignas_function_constant_trailing_initializer_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = kScale;
}
