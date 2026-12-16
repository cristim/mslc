// EXPECT: error sizeof of this expression is not lowered
//
// A comma that ends in an enumerator is a value of the enum, which does not become a vector. Apple: "cannot convert
// between vector values of different size ('E' and 'int3')".
enum E { e0, e1 };

kernel void sizeof_conditional_comma_enumerator_vector_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    int3 v = int3(1);
    static_assert(sizeof(c ? (0, e1) : v) == 16, "enum and int3");
    out[i] = v.x;
}
