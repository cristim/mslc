// EXPECT: valid
//
// A conditional of a pointer and a null pointer constant (a literal 0 of any integer type, or nullptr) is the pointer.
// Apple gives 8 for every line.
kernel void sizeof_conditional_pointer_null(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    float x = 1.0f;
    const float k = 2.0f;
    static_assert(sizeof(c ? &x : 0) == 8 && sizeof(c ? 0 : &x) == 8 && alignof(c ? &x : 0) == 8, "literal zero");
    static_assert(sizeof(c ? &x : 0l) == 8 && sizeof(c ? &x : 0u) == 8 && sizeof(c ? &x : nullptr) == 8, "other nulls");
    static_assert(sizeof(c ? out : 0) == 8 && sizeof(c ? &x : &k) == 8 && sizeof((c ? &x : &x) + 1) == 8, "pointers");
    out[i] = x + k;
}
