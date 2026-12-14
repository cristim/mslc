// EXPECT: valid
//
// Apple accepts alignas from 2^29 to 2^32 and ignores it: alignof and sizeof stay natural, on a struct, a field,
// a local and a file-scope constant. An ignored value drops out of a combination; it is not a clamp.
struct alignas(536870912) S1 { float a; };
struct alignas(1073741824) S2 { float a; };
struct alignas(2147483648u) S3 { float a; };
struct alignas(4294967296ul) S4 { float a; };
struct F { char c; alignas(536870912) float a; };
struct M { float a; };
struct alignas(16) alignas(2147483648u) S5 { float a; };
constant float kBig alignas(1073741824) = 1.0f;
static_assert(alignof(S1) == 4 && sizeof(S1) == 4, "2^29");
static_assert(alignof(S2) == 4 && sizeof(S2) == 4, "2^30");
static_assert(alignof(S3) == 4 && sizeof(S3) == 4, "2^31");
static_assert(alignof(S4) == 4 && sizeof(S4) == 4, "2^32");
static_assert(alignof(F) == 4 && sizeof(F) == 8, "field");
static_assert(alignof(S5) == 16 && sizeof(S5) == 16, "ignored value drops out");
static_assert(alignof(kBig) == 4, "constant");
kernel void alignas_ignored_above_max_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    alignas(2147483648u) float local = kBig;
    out[i] = local;
}
