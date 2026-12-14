// EXPECT: valid
// DISASM: SpecId
//
// alignas before the type, after the name and after the attribute combine by the largest, as Apple does.
alignas(8) constant float kScale alignas(16) [[function_constant(0)]] alignas(32);
static_assert(alignof(kScale) == 32, "align");
kernel void alignas_function_constant_both_sides(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = kScale;
}
