// EXPECT: valid
//
// The address of a place is a pointer, 8 bytes aligned to 8, whatever the place is: a local, a member, an element, an
// array, a matrix column, a pointer, a buffer element. Moving it by an integer keeps the pointer, and the distance
// between two pointers to one type is a long. Apple gives 8 for every line.
struct T { float a; alignas(16) float b; };

kernel void sizeof_address_of(device float *out [[buffer(0)]], constant T *cp [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    T t;
    t.a = 1.0f;
    float x = 1.0f;
    const float k = 2.0f;
    float arr[4] = {1.0f, 2.0f, 3.0f, 4.0f};
    float2x2 m = float2x2(1.0f);
    static_assert(sizeof(&x) == 8 && alignof(&x) == 8, "local");
    static_assert(sizeof(&k) == 8 && sizeof(&t) == 8 && sizeof(&t.b) == 8, "const, struct, member");
    static_assert(sizeof(&arr) == 8 && sizeof(&arr[1]) == 8 && sizeof(&m) == 8 && sizeof(&m[0]) == 8, "array, matrix");
    static_assert(sizeof(&cp) == 8 && sizeof(&*cp) == 8 && sizeof(&cp->b) == 8 && sizeof(&out[i]) == 8, "buffers");
    static_assert(sizeof(&x + 1) == 8 && alignof(&x + 1) == 8 && sizeof(1 + &x) == 8 && sizeof(&x - 1) == 8, "moved");
    static_assert(sizeof(&x - &x) == 8 && sizeof(&x - &k) == 8 && sizeof(&out[1] - out) == 8, "distance");
    out[i] = x + k + arr[1] + t.a + m[0][0] + cp->b;
}
