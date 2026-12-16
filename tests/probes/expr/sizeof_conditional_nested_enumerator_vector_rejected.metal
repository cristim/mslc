// EXPECT: error sizeof of this expression is not lowered
//
// A conditional of two enumerators is a value of the enum, which does not become a vector either. Apple: "cannot
// convert between vector values of different size ('E' and 'int3')".
enum E { e0, e1 };

kernel void sizeof_conditional_nested_enumerator_vector_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    int3 v = int3(1);
    static_assert(sizeof(c ? (c ? e1 : e0) : v) == 16, "enum and int3");
    out[i] = v.x;
}
