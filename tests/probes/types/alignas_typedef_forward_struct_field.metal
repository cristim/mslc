// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// alignas of the typedef name of a forward-declared struct takes the alignment the definition gave it.
// Apple: alignof(T) is 16.
typedef struct Fwd Fwd_t;
struct alignas(16) Fwd { float a; };
struct T { char c; alignas(Fwd_t) char d; };
static_assert(alignof(T) == 16, "field alignas of the typedef");
kernel void alignas_typedef_forward_struct_field(device float *out [[buffer(0)]], device T *t [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = float(t[0].d);
}
