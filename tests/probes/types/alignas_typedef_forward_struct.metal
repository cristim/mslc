// EXPECT: valid
//
// A typedef of a struct that is declared but not yet defined names the struct once it is, so it can be the
// type-id of alignas. Apple accepts it, alignof(S) 4.
typedef struct Fwd Fwd_t;
struct Fwd { float a; };
struct alignas(Fwd_t) S { char c; };
static_assert(alignof(S) == 4 && sizeof(S) == 4, "type-id alignas");
kernel void alignas_typedef_forward_struct(device float *out [[buffer(0)]], device S *s [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = float(s[0].c);
}
