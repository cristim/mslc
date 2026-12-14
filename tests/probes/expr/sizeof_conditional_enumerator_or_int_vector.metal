// EXPECT: valid
//
// A conditional of an enumerator and an int is an int, whichever arm the enumerator is, and an int becomes the
// vector: 16 in Apple. Only a conditional of two enumerators is a value of the enum.
enum E { e0, e1 };

kernel void sizeof_conditional_enumerator_or_int_vector(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    bool c = i > 1u;
    int3 v = int3(1);
    static_assert(sizeof(c ? (c ? e1 : 0) : v) == 16 && sizeof(c ? (c ? 0 : e1) : v) == 16, "int and int3");
    out[i] = v.x;
}
