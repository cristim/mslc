// EXPECT: valid
//
// An aligned that depends on a template parameter, on a forward declaration, is not inherited. Apple: alignof 4.
template <typename X> struct __attribute__((aligned(sizeof(X) * 4))) P;
template <typename X> struct P { X a; };
static_assert(alignof(P<float>) == 4, "not inherited");
kernel void alignas_forward_decl_template_dependent_gnu_dropped(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1.0f;
}
