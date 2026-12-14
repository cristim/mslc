// EXPECT: error sizeof of this expression is not lowered
//
// The distance between pointers to different types is no expression. Apple: "'float *' and 'char *' are not pointers
// to compatible types".
kernel void sizeof_address_distance_mismatch_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float x = 1.0f;
    char c = 1;
    static_assert(sizeof(&x - &c) == 8, "distance");
    out[i] = x + c;
}
