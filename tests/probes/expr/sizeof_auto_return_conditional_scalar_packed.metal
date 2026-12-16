// EXPECT: valid
//
// An auto function returning a conditional of a float and a packed_float3 returns the packed vector, 12 bytes: the
// return type is read from the conditional as written (once a call has deduced it). Apple gives 12; mslc gave 16.
auto pick(bool c, float x, packed_float3 pk) { return c ? x : pk; }

kernel void sizeof_auto_return_conditional_scalar_packed(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    packed_float3 pk = packed_float3(1.0f, 2.0f, 3.0f);
    out[i] = pick(i > 1u, 5.0f, pk).y;
    static_assert(sizeof(pick(i > 1u, 5.0f, pk)) == 12, "packed result");
}
