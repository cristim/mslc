// EXPECT: valid
// __attribute__((aligned(N))) on a local, a for-init variable and a file-scope constant, before the type, between
// the type and the names, and after a name or its array length. Every value is Apple's.
// Before the type or between the type and the names it is on every declarator; after a name it is on that one.
// Unlike alignas it may be below the type's alignment, and alignof of the variable is then that (d, lowS).
// With alignas the largest wins (e, h3). A dropped attribute changes nothing (u), and 1 << 29 is ignored (big).
struct alignas(16) S { float a; };
__attribute__((aligned(16))) constant float g1 = 1, g2 = 2;
constant float __attribute__((aligned(32))) g3 = 1, g4 = 2;
constant float g5 __attribute__((aligned(64))) = 1, g6 = 2, __attribute__((aligned(8))) g7 = 3;
constant float g8[3] __attribute__((aligned(16))) = { 1, 2, 3 };
constant float g9 __attribute__((aligned(2))) = 1;
alignas(8) constant float h1 __attribute__((aligned(2))) = 1;
alignas(8) constant float h2 __attribute__((aligned(32))) = 1;
alignas(32) constant float h3 __attribute__((aligned(8))) = 1;
constant float h4 __attribute__((aligned)) = 1;
static_assert(alignof(g1) == 16 && alignof(g2) == 16, "before the type");
static_assert(alignof(g3) == 32 && alignof(g4) == 32, "between the type and the names");
static_assert(alignof(g5) == 64 && alignof(g6) == 4 && alignof(g7) == 8, "after a name");
static_assert(alignof(g8) == 16 && sizeof(g8) == 12, "after an array length");
static_assert(alignof(g9) == 2 && sizeof(g9) == 4, "below the type's alignment");
static_assert(alignof(h1) == 8 && alignof(h2) == 32 && alignof(h3) == 32 && alignof(h4) == 16, "with alignas, and bare");
kernel void alignas_gnu_variable(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    __attribute__((aligned(16))) float a = 1, b = 2;
    float __attribute__((aligned(32))) c = 3, c2 = 4;
    float d __attribute__((aligned(1))) = 5, d2 = 6;
    alignas(8) float e __attribute__((aligned(32))) = 7;
    float f[3] __attribute__((aligned(16))) = { 1, 2, 3 };
    S lowS __attribute__((aligned(4))) = { 1 };
    float u __attribute__((unused)) = 8;
    float big __attribute__((aligned(1 << 29))) = 9;
    __attribute__((aligned(16))) auto w = 1.0f;
    auto lowAuto __attribute__((aligned(2))) = 1.0f;
    static_assert(alignof(w) == 16 && alignof(lowAuto) == 2, "auto, whose alignof is worked out after its type");
    static_assert(alignof(a) == 16 && alignof(b) == 16 && sizeof(a) == 4, "before the type");
    static_assert(alignof(c) == 32 && alignof(c2) == 32, "between the type and the names");
    static_assert(alignof(d) == 1 && alignof(d2) == 4, "below the type's alignment");
    static_assert(alignof(e) == 32, "with alignas");
    static_assert(alignof(f) == 16 && sizeof(f) == 12, "after an array length");
    static_assert(alignof(lowS) == 4 && sizeof(lowS) == 16, "a struct, lowered");
    static_assert(alignof(u) == 4 && alignof(big) == 4, "ignored");
    float sum = a + b + c + c2 + d + d2 + e + f[1] + lowS.a + u + big + w + lowAuto + g1 + g3 + g5 + g8[1] + g9 + h1 + h2 + h3 + h4;
    for (float x __attribute__((aligned(16))) = 0; x < 2; x += 1) {
        static_assert(alignof(x) == 16, "a for-init variable");
        sum += x;
    }
    out[i] = sum + g2 + g4 + g6 + g7;
}
