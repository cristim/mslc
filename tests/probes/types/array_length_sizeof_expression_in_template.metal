// EXPECT: valid
//
// The length is folded each time the function is lowered, so in a function template it follows the instance: an array
// of sizeof(a) floats is 4 bytes for a char and 64 for a float4. The same in a helper and in a member function, and
// where a declaration sits in a switch. Apple accepts all of it.
template <typename X> X tid(X x) { return x; }
template <typename X> float sized(X a)
{
    float b[sizeof(a)];
    float d[sizeof(tid(a)) + 1];
    static_assert(sizeof(b) == 4 * sizeof(X) && sizeof(d) == 4 * sizeof(X) + 4, "per instance");
    b[sizeof(a) - 1] = 1.0f;
    d[sizeof(a)] = 2.0f;
    return b[sizeof(a) - 1] + d[sizeof(a)];
}
float helper(float q)
{
    auto z = q;
    float b[sizeof(z) * 2];
    static_assert(sizeof(b) == 32, "helper");
    b[7] = q;
    return b[7];
}
struct M {
    float f;
    float get() { auto z = f; float b[sizeof(z)]; b[3] = f; static_assert(sizeof(b) == 16, "member"); return b[3]; }
};

kernel void array_length_sizeof_expression_in_template(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    char c = 1;
    float4 v = float4(1.0f);
    auto ax = 1.0f;
    M m;
    m.f = 1.0f;
    float r = sized(c) + sized(v) + helper(1.0f) + helper(2.0f) + m.get();
    switch (i) {
        float early[sizeof(ax)];
        case 0u: {
            float late[sizeof(ax) + 1];
            static_assert(sizeof(late) == 20, "in a case");
            late[4] = 1.0f;
            r += late[4];
            break;
        }
        default:
            static_assert(sizeof(early) == 16, "before the first case");
            early[3] = 2.0f;
            r += early[3];
            break;
    }
    out[i] = r;
}
