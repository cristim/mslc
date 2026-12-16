// EXPECT: valid
//
// An alignas operand of type uint or long is read at its own value: 2^31 and 2^32 are accepted and ignored like
// every alignment above 2^28, and a small one is honoured. Apple: 4, 4, 4, 4, 16, 16.
struct alignas(1u << 31) A { float a; };
struct alignas(1L << 31) B { float a; };
struct alignas(2147483647u + 1u) C { float a; };
struct alignas(1L << 32) D { float a; };
struct alignas(1L << 4) E { float a; };
struct alignas(8u * 2u) F { float a; };
static_assert(alignof(A) == 4 && alignof(B) == 4 && alignof(C) == 4 && alignof(D) == 4, "ignored");
static_assert(alignof(E) == 16 && alignof(F) == 16, "honoured");
kernel void alignas_unsigned_and_long_ignored_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
