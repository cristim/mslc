// EXPECT: valid
// A packed left operand gives a packed sum, also as a braced list: Apple gives 12.
kernel void auto_packed_brace_sum(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto sum = packed_float3{1.0f, 2.0f, 3.0f} + packed_float3{1.0f, 2.0f, 3.0f};
    static_assert(sizeof(sum) == 12, "packed");
    out[i] = sum.x;
}
