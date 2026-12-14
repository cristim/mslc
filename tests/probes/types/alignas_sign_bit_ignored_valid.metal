// EXPECT: valid
//
// 1 << 31 and -2147483647 - 1 are INT_MIN, which Apple reads as the unsigned 2^31 and, like every alignment from
// 2^29 to 2^32, accepts and ignores: the struct, the field and the local keep their own alignment. The same holds
// for aligned and for a class template's alignas(1 << N).
struct alignas(1 << 31) S { float a; alignas(-2147483647 - 1) float b; };
static_assert(alignof(S) == 4 && sizeof(S) == 8, "ignored on the struct and the field");
struct __attribute__((aligned(1 << 31))) G { float a; };
static_assert(alignof(G) == 4, "ignored for aligned");
template <int N> struct alignas(1 << N) W { float a; };
static_assert(alignof(W<31>) == 4 && alignof(W<4>) == 16, "ignored at 31, honoured at 4");
kernel void alignas_sign_bit_ignored_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    alignas(1 << 31) float x = 1.0f;
    static_assert(alignof(x) == 4, "ignored on the local");
    out[i] = x;
}
