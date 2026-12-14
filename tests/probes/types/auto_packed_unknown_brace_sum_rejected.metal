// EXPECT: error sizeof of this expression is not lowered
//
// A sum of two braced lists of a packed vector type is not typed without evaluating it and may be packed (it is:
// Apple gives 12). The size of the auto is refused. Apple accepts this.
kernel void auto_packed_unknown_brace_sum_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    auto sum = packed_float3{1.0f, 2.0f, 3.0f} + packed_float3{1.0f, 2.0f, 3.0f};
    static_assert(sizeof(sum) == 12, "packed");
    out[i] = sum.x;
}
