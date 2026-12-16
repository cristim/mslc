// EXPECT: error sizeof of this expression is not lowered
//
// A floating scalar does not become a vector of integers in arithmetic. Apple: "cannot convert between vector values
// of different size ('int3' and 'float')".
kernel void sizeof_float_scalar_int_vector_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    int3 iv = int3(1);
    static_assert(sizeof(iv * 2.0f) == 16, "int3 and float");
    out[i] = iv.x;
}
