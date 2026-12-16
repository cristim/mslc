// EXPECT: valid
//
// A sizeof is a 64-bit unsigned value in a constant expression, so it shifts past 32 bits. Apple: this value.
static_assert((sizeof(float) << 40) == 4398046511104, "");
kernel void constant_sizeof_is_unsigned_long(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
