// EXPECT: valid
//
// An ignored alignas (above 2^28) on the forward declaration matches any alignas on the definition. Apple accepts
// it: alignof 8. (Apple's code generator crashes when a kernel uses such a struct, so none does here.)
struct alignas(1073741824) Fwd;
struct alignas(8) Fwd { float a; };
static_assert(alignof(Fwd) == 8, "align");
kernel void alignas_forward_decl_ignored_valid(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
