// EXPECT: error less than
//
// alignas below the type's natural alignment after the attribute is refused. Apple refuses it too.
constant float kScale [[function_constant(0)]] alignas(2);
kernel void alignas_function_constant_under_aligned_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = kScale;
}
