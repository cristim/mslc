// EXPECT: valid
//
// An aligned attribute on a declaration before any alignas is not compared with it. Apple accepts both orders
// and keeps alignof 16.
struct __attribute__((aligned(16))) F;
struct alignas(8) F { float a; };
static_assert(alignof(F) == 16, "inherited");
struct alignas(8) G;
struct alignas(8) __attribute__((aligned(4))) G { float a; };
static_assert(alignof(G) == 8, "lower aligned has no effect");
struct alignas(8) H;
struct __attribute__((aligned(16))) H;
struct alignas(16) H { float a; };
static_assert(alignof(H) == 16, "accumulated 16");
kernel void alignas_forward_decl_gnu_before_alignas_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
