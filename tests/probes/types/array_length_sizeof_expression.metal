// EXPECT: valid
// DISASM-MATCH: %_arr_float_uint_16 = OpTypeArray %float %uint_16
// DISASM-MATCH: %_arr_float_uint_5 = OpTypeArray %float %uint_5
//
// A local array whose length is sizeof or alignof of an expression: a member, an auto local, arithmetic, a call, a
// conditional. The parser cannot type those, so the length is folded when the local is lowered, and sizeof of the
// array waits with it. Every size was read from Apple (16 floats for alignof(t.b), 5 for sizeof(x) + 1).
struct T { float a; alignas(16) float b; float3 v; };
float plain(float x) { return x; }
template <typename X> X tid(X x) { return x; }

kernel void array_length_sizeof_expression(device float *out [[buffer(0)]], constant T *cp [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    T t;
    t.a = 1.0f;
    bool c = i > 1u;
    float x = 1.0f;
    auto ax = 1.0f;
    auto ac = (char)1;
    float4 v = float4(1.0f);
    const int two = 2;
    float member[alignof(t.b)];
    float arrow[sizeof(cp->v)], element[sizeof(cp[0].a)];
    float automatic[sizeof(ax)] = {1.0f, 2.0f, 3.0f, 4.0f};
    char narrow[sizeof(ac)] = {1};
    float sum[sizeof(x) + 1] = {1.0f, 2.0f, 3.0f, 4.0f, 5.0f};
    float called[sizeof(plain(x))], instance[sizeof(tid(v))], address[sizeof(&x)], chosen[sizeof(c ? x : v)];
    float named[sizeof(ax) + two], truth[sizeof(ax) == 4];
    float grid[sizeof(ac) + 1][alignof(t.b)];
    float again[sizeof(automatic)];
    static_assert(sizeof(member) == 64 && sizeof(arrow) == 64 && sizeof(element) == 16, "members");
    static_assert(sizeof(automatic) == 16 && sizeof(narrow) == 1 && sizeof(sum) == 20, "auto locals, arithmetic");
    static_assert(sizeof(called) == 16 && sizeof(instance) == 64 && sizeof(address) == 32 && sizeof(chosen) == 64, "typed");
    static_assert(sizeof(named) == 24 && sizeof(truth) == 4 && sizeof(grid) == 128 && sizeof(grid[0]) == 64, "folded");
    static_assert(sizeof(again) == 64 && sizeof(automatic) / sizeof(automatic[0]) == 4, "a length from a waiting array");
    member[15] = 1.0f;
    grid[1][15] = 2.0f;
    for (uint j = 0; j < sizeof(sum) / sizeof(sum[0]); ++j) {
        x += sum[j] + automatic[j % 4u];
    }
    out[i] = x + member[15] + grid[1][15] + narrow[0] + t.a + cp->a;
}
