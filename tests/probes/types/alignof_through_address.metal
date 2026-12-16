// EXPECT: valid
//
// What an address points at is the type of the place it was taken of, so *&x, (&x)[0], *(&x + 1) and (&t)->b are
// sized and aligned as values of that type. The alignas of a local is not part of its type (alignof(*&al) is 4);
// that of a member is kept, as for t.b. Every value was read from Apple.
struct T { float a; alignas(16) float b; float3 v; };

kernel void alignof_through_address(device float *out [[buffer(0)]], constant T *cp [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    T t;
    t.a = 1.0f;
    float x = 1.0f;
    alignas(32) float al = 1.0f;
    packed_float3 pk = packed_float3(1.0f);
    float arr[4] = {1.0f, 2.0f, 3.0f, 4.0f};
    static_assert(alignof(*&x) == 4 && sizeof(*&x) == 4 && alignof(*&al) == 4, "local");
    static_assert(alignof(*&t) == 16 && sizeof(*&t) == 48 && alignof(*&t.b) == 4, "struct");
    static_assert(sizeof(*&pk) == 12 && sizeof(*&arr[1]) == 4, "packed, element");
    static_assert(sizeof((&x)[0]) == 4 && sizeof((&x)[i]) == 4 && alignof(*(&x + 1)) == 4, "indexed");
    static_assert(sizeof(*(1 + &x)) == 4 && sizeof(*(&arr[0] + 1)) == 4 && sizeof((&arr[0])[2]) == 4, "moved");
    static_assert(sizeof((&t)->b) == 4 && alignof((&t)->b) == 16 && sizeof((&t)->v) == 16, "member");
    static_assert(alignof((&t + 1)->b) == 16 && alignof((&*cp)->b) == 16, "member of a moved address");
    out[i] = x + al + pk.x + arr[1] + t.a + cp->b;
}
