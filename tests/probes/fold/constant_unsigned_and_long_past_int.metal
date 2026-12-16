// EXPECT: valid
//
// A constant expression is folded in its own type: a uint holds up to UINT_MAX and a long 64 bits, so a value
// past INT_MAX is a constant when its type holds it. Each value is Apple's.
static_assert((1u << 31) == 2147483648 && ((1u << 31) >> 31) == 1 && (1u << 31) / 65536 == 32768, "a uint");
static_assert((2147483647u + 1u) / 2 == 1073741824 && (0x80000000 >> 31) == 1, "a uint sum, and a hex literal");
static_assert((1L << 31) == 2147483648L && ((1L << 40) >> 30) == 1024 && 2147483648 / 2 == 1073741824, "a long");
static_assert(65536L * 65536L == 4294967296 && 2147483647 + 1L == 2147483648 && -(1L << 32) == -4294967296, "long arithmetic");
static_assert((1L << 63) < 0 && ((1L << 62) >> 61) == 2 && -1 < (1L << 31), "the smallest long, as 1 << 31 is INT_MIN");
static_assert((1 ? 1u << 31 : 0u) > 0 && (1L << 31) + 1u == 2147483649L, "a conditional and a mixed sum");
static_assert((((1 ? 1L : 2L) << 40) >> 38) == 4 && ((long(sizeof(float)) << 33) >> 33) == 4, "a long conditional, a cast");
static_assert(((!0u) << 31) < 0, "!0u is the int 1, so this is INT_MIN");
static_assert(-1L < 1u && 2u - 3L == -1 && -1L + 1u == 0, "a long beside a uint is a long, so nothing wraps");
static_assert((-1 >> 1u) == -1 && ((1u < 2) - 5) < 0, "a shift count and a comparison make nothing unsigned");
constant uint wrapped = 1 << 31;
constant long widened = 1 << 31;
constant long wide = 1L << 31;
static_assert(wrapped == 2147483648 && wrapped / 65536 == 32768, "INT_MIN converts to a uint by its bits");
static_assert(widened < 0 && widened / 65536 == -32768 && wide + wide == 4294967296, "and to a long by its value");
enum Big { Top = 1u << 31 };
static_assert(Top == 2147483648 && sizeof(Big) == 4, "an unsigned enumerator");
kernel void constant_unsigned_and_long_past_int(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    float a[(1u << 31) >> 29];
    float b[(1L << 33) >> 31];
    static_assert(sizeof(a) == 16 && sizeof(b) == 16, "as array lengths");
    a[3] = 1.0f;
    b[3] = 2.0f;
    out[i] = a[3] + b[3];
}
