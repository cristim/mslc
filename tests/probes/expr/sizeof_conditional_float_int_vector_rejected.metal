// EXPECT: error sizeof of this expression is not lowered
//
// A floating scalar does not become a vector of integers. Apple: "cannot convert between vector values of different
// size ('float' and 'int4')".
kernel void sizeof_conditional_float_int_vector_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    float x = 1.0f;
    int4 iv = int4(1);
    static_assert(sizeof(c ? x : iv) == 16, "float and int4");
    out[i] = x + iv.x;
}
