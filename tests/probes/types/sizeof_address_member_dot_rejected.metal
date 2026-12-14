// EXPECT: error sizeof of this expression is not lowered
//
// A member of an address is named with "->". Apple: "member reference type 'T *' is a pointer; did you mean to use
// '->'?".
struct T { float a; float b; };

kernel void sizeof_address_member_dot_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    T t;
    t.a = 1.0f;
    static_assert(sizeof((&t).b) == 4, "dot");
    out[i] = t.a;
}
