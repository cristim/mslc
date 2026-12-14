// EXPECT: valid
// DISASM: SpecId
//
// alignas after a [[function_constant]] attribute. Apple accepts it, with alignof 16.
constant float kScale [[function_constant(0)]] alignas(16);
static_assert(alignof(kScale) == 16, "align");
kernel void alignas_function_constant_trailing(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = kScale;
}
