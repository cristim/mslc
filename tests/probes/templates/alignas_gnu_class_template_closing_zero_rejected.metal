// EXPECT: error requested alignment is not a power of 2
//
// Apple: "requested alignment is not a power of 2", in a template that is never instantiated: a list that names
// no parameter is checked where it is written.
template <typename T> struct S { T a; } __attribute__((aligned(0)));
kernel void alignas_gnu_class_template_closing_zero_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = 1;
}
