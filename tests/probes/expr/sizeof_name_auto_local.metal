// EXPECT: valid
//
// Apple gives 8 (the pointer an auto deduces). The parser records no type for an auto, so an array length from its
// size waits for lowering, which sizes the pointer: 8 floats, and the file-scope q (20) it hides is not sized instead.
constant float q[5] = {1, 2, 3, 4, 5};

kernel void sizeof_name_auto_local(device float *out [[buffer(0)]])
{
    float table[6];
    table[0] = 2.0f;
    auto q = table;
    float a[sizeof(q)];
    static_assert(sizeof(a) == 32, "eight floats");
    a[7] = 1.0f;
    out[0] = a[7] + q[0];
}
